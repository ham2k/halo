// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// See halo_modem.h. Part of halo_audio.c's translation unit, after the
// engine: a modem reads the engine's taps directly.
//
// The host does everything a kind should not have to: the thread, the tap,
// one channel of the source, the kind's rate, the parameters and tracks
// posted from Dart, the events and their times. A kind sees mono samples at
// its own rate and says what it found through ModemEmit.
//
// A source of two channels is read on its left alone: a radio's codec puts
// its main receiver there and the sub receiver on the right, and the main
// receiver is the one the radio's dial says where it is. A mix would read
// both, at the main receiver's frequency.

#include "halo_modem.h"

#include <stdarg.h>

#define MODEM_READ_FRAMES 4800        // 100 ms at the engine's rate
#define MODEM_IDLE_MS 20              // the thread's sleep when the tap is empty
#define MODEM_POST_INTERVAL_NS 200000000ull
#define MODEM_TAP_SECONDS 10  // the most a tap holds: a busy FT8 slot's decode holds the thread for seconds on a slow machine
#define MODEM_EVENTS_MAX (256 * 1024) // bytes waiting before new events are lost
#define MODEM_CONTROLS_MAX 64
#define MODEM_DECIMATOR_TAPS_PER_STEP 8
#define MODEM_PI 3.14159265358979323846

// --- What a kind says, and how --------------------------------------------------

typedef struct ModemEmit ModemEmit;

struct ModemEmit {
  struct HaloModem* modem;
  // Added to every frequency the kind says: an IQ channel's carrier, less
  // the pitch it hands its kind.
  double hz_offset;
  // The input frame the kind's frame 0 sits at, and input frames per kind frame.
  int64_t frame_base;
  double frame_scale;
};

#define MODEM_STREAM_ACQUIRING 0
#define MODEM_STREAM_LOCKED 1
#define MODEM_STREAM_LOST 2

typedef struct {
  const char* id;
  int rate;  // divides HALO_AUDIO_ENGINE_RATE
  void* (*create)(void);
  void (*destroy)(void* self);
  // 0, or -1 for a key it does not have. With [self] NULL it only answers
  // whether it has [key].
  int (*set)(void* self, const char* key, double value);
  void (*track)(void* self, int64_t stream, double hz, double width, ModemEmit* emit);
  void (*untrack)(void* self, int64_t stream, ModemEmit* emit);
  // [first] is the index of x[0] on the kind's own timeline, at its rate.
  void (*process)(void* self, const float* x, int n, int64_t first, ModemEmit* emit);
  // The tap lost the frames up to [first]: what comes next does not follow
  // on from what came before.
  void (*gap)(void* self, int64_t first, ModemEmit* emit);
  // Words to read more readily, replacing those given before; NULL for a
  // kind that takes none.
  void (*hint)(void* self, const char* words);
} ModemKind;

// A stream's state and figures; NAN for a figure the kind does not have.
static void modem_emit_stream(ModemEmit* emit, int64_t stream, int state, double hz, double width, double snr_db, double wpm);
// Text heard on [stream], the first of it at [frame] on the kind's timeline;
// [voice], which of the stations heard on the stream sent it, or -1.
static void modem_emit_text(ModemEmit* emit, int64_t stream, const char* text, int final, int64_t frame, double snr_db, double confidence,
                            double wpm, int voice);
// An id for a stream the kind found itself.
static int64_t modem_new_stream_id(ModemEmit* emit);
// A message a framed mode decoded whole: its slot's start in UTC
// milliseconds, its time from the slot's nominal start, its audio frequency,
// its SNR in 2500 Hz.
static void modem_emit_decode(ModemEmit* emit, const char* mode, int64_t slot_ms, double dt, double hz, double snr_db, const char* text);
// A framed mode's slot read whole, whatever it held: [decodes] messages,
// each already emitted. A sequence waits on it to answer what the slot said.
static void modem_emit_slot(ModemEmit* emit, const char* mode, int64_t slot_ms, int decodes);
// The range an IQ kind reads, on the air, each time it is set or the IQ
// moves: NAN for both when none of the range lies in the IQ.
static void modem_emit_range(ModemEmit* emit, double from_hz, double to_hz);
// Whether an IQ kind's search finds impulses in every frame it looks at.
static void modem_emit_impulses(ModemEmit* emit, int on);
// When [frame] on the kind's timeline was heard, in seconds of UTC; NAN
// before the tap has stamped. Fed offline, frame 0 is UTC's epoch.
static double modem_utc_s(ModemEmit* emit, int64_t frame);

// A kind that reads IQ (§ IQ): complex samples at whatever rate the radio
// gives them, around a centre frequency, rather than one channel of audio.
typedef struct {
  const char* id;
  void* (*create)(void);
  void (*destroy)(void* self);
  int (*set)(void* self, const char* key, double value);
  // What follows is at [rate] complex samples a second, centred on
  // [center_hz]: everything read before is somewhere else.
  void (*retune)(void* self, int rate, double center_hz, int64_t first, ModemEmit* emit);
  // [n] samples, interleaved I and Q; [first] is x[0]'s index on the input's timeline.
  void (*process)(void* self, const float* iq, int n, int64_t first, ModemEmit* emit);
  void (*gap)(void* self, int64_t first, ModemEmit* emit);
  void (*hint)(void* self, const char* words);  // as ModemKind's
} ModemIqKind;

// --- What kinds share ------------------------------------------------------------

#define MODEM_LOWPASS_MAX_STAGES 3

// A Butterworth low-pass of twice [stages] poles, as biquads.
typedef struct {
  int stages;
  double b0[MODEM_LOWPASS_MAX_STAGES], b1[MODEM_LOWPASS_MAX_STAGES], b2[MODEM_LOWPASS_MAX_STAGES];
  double a1[MODEM_LOWPASS_MAX_STAGES], a2[MODEM_LOWPASS_MAX_STAGES];
} ModemLowpass;

static void modem_lowpass(ModemLowpass* f, int stages, double cutoff_hz, int rate) {
  f->stages = stages;
  double w0 = 2 * MODEM_PI * cutoff_hz / rate;
  for (int s = 0; s < stages; s++) {
    double q = 1 / (2 * cos(MODEM_PI * (2 * s + 1) / (4 * stages)));
    double alpha = sin(w0) / (2 * q), a0 = 1 + alpha;
    f->b0[s] = (1 - cos(w0)) / 2 / a0;
    f->b1[s] = (1 - cos(w0)) / a0;
    f->b2[s] = f->b0[s];
    f->a1[s] = -2 * cos(w0) / a0;
    f->a2[s] = (1 - alpha) / a0;
  }
}

// One sample through [f], each stage's state in [z]: transposed direct form II.
static double modem_lowpass_run(const ModemLowpass* f, double z[][2], double x) {
  for (int s = 0; s < f->stages; s++) {
    double y = f->b0[s] * x + z[s][0];
    z[s][0] = f->b1[s] * x - f->a1[s] * y + z[s][1];
    z[s][1] = f->b2[s] * x - f->a2[s] * y;
    x = y;
  }
  return x;
}

// The power at [hz] in [window] samples of the ring [ring] ([ring_len]
// long) from [start] on, through the window [shape]: Goertzel.
static double modem_goertzel(const float* ring, int ring_len, int start, const float* shape, int window, double hz, int rate) {
  double coeff = 2 * cos(2 * MODEM_PI * hz / rate);
  double s1 = 0, s2 = 0;
  for (int i = 0; i < window; i++) {
    double s = ring[(start + i) % ring_len] * shape[i] + coeff * s1 - s2;
    s2 = s1;
    s1 = s;
  }
  return s1 * s1 + s2 * s2 - coeff * s1 * s2;
}

#include "halo_modem_cw.c"
#include "halo_modem_rtty.c"
#include "halo_modem_ftx.c"
#include "halo_modem_skim.c"

static const ModemKind* const g_modem_kinds[] = {&g_modem_cw, &g_modem_rtty, &g_modem_ft8, &g_modem_ft4};
static const ModemIqKind* const g_modem_iq_kinds[] = {&g_modem_cwskim, &g_modem_rttyskim};

static const ModemIqKind* modem_iq_kind(const char* id) {
  if (id == NULL) return NULL;
  for (size_t i = 0; i < sizeof g_modem_iq_kinds / sizeof g_modem_iq_kinds[0]; i++) {
    if (strcmp(g_modem_iq_kinds[i]->id, id) == 0) return g_modem_iq_kinds[i];
  }
  return NULL;
}

static const ModemKind* modem_kind(const char* id) {
  if (id == NULL) return NULL;
  for (size_t i = 0; i < sizeof g_modem_kinds / sizeof g_modem_kinds[0]; i++) {
    if (strcmp(g_modem_kinds[i]->id, id) == 0) return g_modem_kinds[i];
  }
  return NULL;
}

// --- The modem --------------------------------------------------------------------

#define MODEM_CONTROL_SET 0
#define MODEM_CONTROL_TRACK 1
#define MODEM_CONTROL_UNTRACK 2

typedef struct {
  int type;
  char key[32];
  double value;
  int64_t stream;
  double hz;
  double width;
} ModemControl;

struct HaloModem {
  const ModemKind* kind;      // an audio kind's, or
  const ModemIqKind* iq_kind; // an IQ kind's
  void* self;
  int decimation;
  int input_rate;             // what the input's frames count at: the engine's, or the IQ's
  HaloAudioEngine* engine;  // NULL for one fed by halo_modem_feed
  int32_t tap;
  Endpoint* tap_endpoint;   // open until halo_modem_close, after the thread
  int channels;
  HaloAudioPort port;
  int64_t token;

  ma_thread thread;
  int has_thread;
  volatile ma_uint32 stop;

  ma_mutex lock;  // controls, hint, events, next_stream
  ModemControl controls[MODEM_CONTROLS_MAX];
  int control_count;
  char* hint;  // the words posted since the last block, or NULL
  char* events;
  size_t event_len;
  size_t event_cap;
  ma_uint32 events_lost;
  int64_t next_stream;
  uint64_t posted_ns;

  // The thread's (or the feeder's) alone.
  float* frames;        // what the tap gave, interleaved
  float* mono;          // the kind's rate
  float* history;       // the decimator's, a ring of the last taps' worth of input
  float* coefficients;  // the decimator's low-pass, as long as history
  int taps;
  int history_at;
  int phase;            // input frames since the last output, mod decimation
  int64_t input_frames; // input frames through the decimator
  int64_t kind_frames;  // output frames handed to the kind
  int64_t stamp_frame;  // the tap's latest stamp: a frame on its timeline
  double stamp_us;      // and when it was written; -1 frame for none
  double utc0_us;       // UTC at the tap's frame 0, on the system's clock, as the stamps settle on it
  int has_utc;
  ModemEmit emit;

  // An IQ modem's ring, written by halo_modem_write_iq under the lock: one
  // timeline of complex frames, [iq_start] where the latest rate and centre
  // began.
  float* iq_ring;
  int iq_capacity;
  int64_t iq_written;
  int64_t iq_start;
  int iq_rate;
  double iq_center;
  int iq_generation;
  double iq_stamp_us;
  // The reader's.
  int64_t iq_read;
  int iq_seen;
  float* iq_block;
};

static void modem_set_error(char* err, int err_len, const char* message) {
  if (err != NULL && err_len > 0) snprintf(err, (size_t)err_len, "%s", message);
}

// A low-pass at 45% of the kind's rate, Blackman-windowed, at the engine's
// rate: what comes through to the kind folds nothing back from above it.
static int modem_decimator_init(HaloModem* m) {
  int d = m->decimation;
  m->taps = d == 1 ? 1 : MODEM_DECIMATOR_TAPS_PER_STEP * d + 1;
  m->history = (float*)calloc((size_t)m->taps, sizeof(float));
  m->coefficients = (float*)calloc((size_t)m->taps, sizeof(float));
  if (m->history == NULL || m->coefficients == NULL) return -1;
  if (d == 1) {
    m->coefficients[0] = 1;
    return 0;
  }
  double cutoff = 0.45 * m->kind->rate / HALO_AUDIO_ENGINE_RATE;  // cycles per input sample
  double sum = 0;
  int mid = m->taps / 2;
  for (int i = 0; i < m->taps; i++) {
    int k = i - mid;
    double sinc = k == 0 ? 2 * cutoff : sin(2 * MODEM_PI * cutoff * k) / (MODEM_PI * k);
    double w = 0.42 - 0.5 * cos(2 * MODEM_PI * i / (m->taps - 1)) + 0.08 * cos(4 * MODEM_PI * i / (m->taps - 1));
    m->coefficients[i] = (float)(sinc * w);
    sum += sinc * w;
  }
  for (int i = 0; i < m->taps; i++) m->coefficients[i] = (float)(m->coefficients[i] / sum);
  return 0;
}

static HaloModem* modem_create(const char* kind_id, char* err, int err_len) {
  const ModemKind* kind = modem_kind(kind_id);
  if (kind == NULL) {
    modem_set_error(err, err_len, modem_iq_kind(kind_id) != NULL ? "a modem that reads IQ" : "no such modem");
    return NULL;
  }
  HaloModem* m = (HaloModem*)calloc(1, sizeof(HaloModem));
  if (m == NULL) {
    modem_set_error(err, err_len, "out of memory");
    return NULL;
  }
  m->kind = kind;
  m->decimation = HALO_AUDIO_ENGINE_RATE / kind->rate;
  m->input_rate = HALO_AUDIO_ENGINE_RATE;
  m->tap = -1;
  m->next_stream = 1;
  m->stamp_frame = -1;
  m->emit.modem = m;
  m->emit.frame_scale = m->decimation;
  m->frames = (float*)calloc((size_t)MODEM_READ_FRAMES * 2, sizeof(float));
  m->mono = (float*)calloc((size_t)MODEM_READ_FRAMES, sizeof(float));
  if (m->frames == NULL || m->mono == NULL || modem_decimator_init(m) != 0 || ma_mutex_init(&m->lock) != MA_SUCCESS) {
    free(m->frames);
    free(m->mono);
    free(m->history);
    free(m->coefficients);
    free(m);
    modem_set_error(err, err_len, "out of memory");
    return NULL;
  }
  m->self = kind->create();
  if (m->self == NULL) {
    ma_mutex_uninit(&m->lock);
    free(m->frames);
    free(m->mono);
    free(m->history);
    free(m->coefficients);
    free(m);
    modem_set_error(err, err_len, "out of memory");
    return NULL;
  }
  return m;
}

// --- Events ----------------------------------------------------------------------

// Appends [line] and a newline under the lock; a line that would take the
// waiting events past their limit is lost, and counted.
static void modem_append(HaloModem* m, const char* line, size_t len) {
  ma_mutex_lock(&m->lock);
  if (m->event_len + len + 1 > MODEM_EVENTS_MAX) {
    m->events_lost++;
  } else {
    if (m->event_len + len + 1 > m->event_cap) {
      size_t cap = m->event_cap == 0 ? 4096 : m->event_cap;
      while (cap < m->event_len + len + 1) cap *= 2;
      char* grown = (char*)realloc(m->events, cap);
      if (grown == NULL) {
        m->events_lost++;
        ma_mutex_unlock(&m->lock);
        return;
      }
      m->events = grown;
      m->event_cap = cap;
    }
    memcpy(m->events + m->event_len, line, len);
    m->events[m->event_len + len] = '\n';
    m->event_len += len + 1;
  }
  ma_mutex_unlock(&m->lock);
}

typedef struct {
  char text[1024];
  size_t len;
} ModemLine;

static void line_add(ModemLine* l, const char* format, ...) {
  if (l->len >= sizeof l->text) return;
  va_list args;
  va_start(args, format);
  int n = vsnprintf(l->text + l->len, sizeof l->text - l->len, format, args);
  va_end(args);
  if (n > 0) l->len += (size_t)n;
  if (l->len > sizeof l->text) l->len = sizeof l->text;
}

// Written as integers, never through %f or %g: those take the decimal
// separator from the process's locale, a comma in much of Europe, which
// JSON does not read. Three decimals.
static void line_number(ModemLine* l, const char* key, double value) {
  if (isnan(value) || isinf(value) || fabs(value) > 1e15) {
    line_add(l, ",\"%s\":null", key);
    return;
  }
  long long thousandths = llround(fabs(value) * 1000);
  line_add(l, ",\"%s\":%s%lld.%03lld", key, value < 0 && thousandths > 0 ? "-" : "", thousandths / 1000, thousandths % 1000);
}

// [text] as a JSON string: quotes, backslashes and control characters escaped.
static void line_string(ModemLine* l, const char* key, const char* text) {
  line_add(l, ",\"%s\":\"", key);
  for (const unsigned char* c = (const unsigned char*)text; *c; c++) {
    if (*c == '"' || *c == '\\') line_add(l, "\\%c", *c);
    else if (*c < 0x20) line_add(l, "\\u%04x", *c);
    else line_add(l, "%c", *c);
  }
  line_add(l, "\"");
}

static const char* modem_state_name(int state) {
  switch (state) {
    case MODEM_STREAM_LOCKED: return "locked";
    case MODEM_STREAM_LOST: return "lost";
    default: return "acquiring";
  }
}

static void modem_emit_stream(ModemEmit* emit, int64_t stream, int state, double hz, double width, double snr_db, double wpm) {
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"stream\",\"id\":%lld,\"state\":\"%s\"", (long long)stream, modem_state_name(state));
  line_number(&l, "hz", hz + emit->hz_offset);
  line_number(&l, "width", width);
  line_number(&l, "snr", snr_db);
  line_number(&l, "wpm", wpm);
  line_add(&l, "}");
  modem_append(emit->modem, l.text, l.len);
}

static void modem_emit_text(ModemEmit* emit, int64_t stream, const char* text, int final, int64_t frame, double snr_db, double confidence,
                            double wpm, int voice) {
  HaloModem* m = emit->modem;
  int64_t input_frame = emit->frame_base + llround((double)frame * emit->frame_scale);
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"text\",\"stream\":%lld,\"final\":%s,\"frame\":%lld", (long long)stream, final ? "true" : "false",
           (long long)input_frame);
  line_string(&l, "text", text);
  if (m->stamp_frame >= 0) line_add(&l, ",\"us\":%lld", llround(m->stamp_us + (double)(input_frame - m->stamp_frame) * 1e6 / m->input_rate));
  line_number(&l, "snr", snr_db);
  line_number(&l, "conf", confidence);
  line_number(&l, "wpm", wpm);
  if (voice >= 0) line_add(&l, ",\"voice\":%d", voice);
  line_add(&l, "}");
  modem_append(m, l.text, l.len);
}

static void modem_emit_decode(ModemEmit* emit, const char* mode, int64_t slot_ms, double dt, double hz, double snr_db, const char* text) {
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"decode\"");
  line_string(&l, "mode", mode);
  line_add(&l, ",\"slot\":%lld", (long long)slot_ms);
  line_number(&l, "dt", dt);
  line_number(&l, "hz", hz + emit->hz_offset);
  line_number(&l, "snr", snr_db);
  line_string(&l, "text", text);
  line_add(&l, "}");
  modem_append(emit->modem, l.text, l.len);
}

static void modem_emit_range(ModemEmit* emit, double from_hz, double to_hz) {
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"range\"");
  line_number(&l, "from", from_hz);
  line_number(&l, "to", to_hz);
  line_add(&l, "}");
  modem_append(emit->modem, l.text, l.len);
}

static void modem_emit_impulses(ModemEmit* emit, int on) {
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"impulses\",\"on\":%s}", on ? "true" : "false");
  modem_append(emit->modem, l.text, l.len);
}

static void modem_emit_slot(ModemEmit* emit, const char* mode, int64_t slot_ms, int decodes) {
  ModemLine l = {{0}, 0};
  line_add(&l, "{\"t\":\"slot\"");
  line_string(&l, "mode", mode);
  line_add(&l, ",\"slot\":%lld,\"decodes\":%d}", (long long)slot_ms, decodes);
  modem_append(emit->modem, l.text, l.len);
}

// The system's clock, in microseconds since 1970. FT8's slots are UTC's,
// whatever the app's clock is told.
static double real_us(void) {
#if defined(_WIN32)
  FILETIME ft;
  GetSystemTimePreciseAsFileTime(&ft);
  uint64_t ticks = ((uint64_t)ft.dwHighDateTime << 32) | ft.dwLowDateTime;  // 100 ns since 1601
  return (double)(ticks - 116444736000000000ull) / 10.0;
#else
  struct timespec ts;
  clock_gettime(CLOCK_REALTIME, &ts);
  return (double)ts.tv_sec * 1e6 + (double)ts.tv_nsec / 1000.0;
#endif
}

// Each stamp is when audio arrived, late by however long the network or the
// driver held it: audio from a LAN radio over Wi-Fi comes tens of
// milliseconds late, by a different amount each time. Taken whole, each
// stamp would move FT8's slot under the audio already gathered in it. So a
// stamp moves the clock a little, and only one off by a jump — the system's
// clock stepped — resets it.
#define MODEM_UTC_SETTLING 32
#define MODEM_UTC_JUMP_US 500000.0

static void modem_settle_utc(HaloModem* m, double utc0_us) {
  if (!m->has_utc || fabs(utc0_us - m->utc0_us) > MODEM_UTC_JUMP_US) {
    m->utc0_us = utc0_us;
    m->has_utc = 1;
    return;
  }
  m->utc0_us += (utc0_us - m->utc0_us) / MODEM_UTC_SETTLING;
}

static double modem_utc_s(ModemEmit* emit, int64_t frame) {
  HaloModem* m = emit->modem;
  if (m->engine == NULL) return (double)frame / m->kind->rate;
  if (!m->has_utc) return NAN;
  int64_t engine_frame = frame * m->decimation;
  return (m->utc0_us + (double)engine_frame * 1e6 / HALO_AUDIO_ENGINE_RATE) / 1e6;
}

static int64_t modem_new_stream_id(ModemEmit* emit) {
  HaloModem* m = emit->modem;
  ma_mutex_lock(&m->lock);
  int64_t id = m->next_stream++;
  ma_mutex_unlock(&m->lock);
  return id;
}

// --- Running the kind ---------------------------------------------------------------

// The controls posted since the last block, applied in the order they came.
static void modem_apply_controls(HaloModem* m) {
  ModemControl pending[MODEM_CONTROLS_MAX];
  ma_mutex_lock(&m->lock);
  int count = m->control_count;
  memcpy(pending, m->controls, sizeof(ModemControl) * (size_t)count);
  m->control_count = 0;
  char* hint = m->hint;
  m->hint = NULL;
  ma_mutex_unlock(&m->lock);
  if (hint != NULL) {
    if (m->iq_kind != NULL) m->iq_kind->hint(m->self, hint);
    else m->kind->hint(m->self, hint);
    free(hint);
  }
  for (int i = 0; i < count; i++) {
    ModemControl* c = &pending[i];
    if (m->iq_kind != NULL) {
      if (c->type == MODEM_CONTROL_SET) m->iq_kind->set(m->self, c->key, c->value);
    } else if (c->type == MODEM_CONTROL_SET) m->kind->set(m->self, c->key, c->value);
    else if (c->type == MODEM_CONTROL_TRACK) m->kind->track(m->self, c->stream, c->hz, c->width, &m->emit);
    else m->kind->untrack(m->self, c->stream, &m->emit);
  }
}

// The tap lost what came before [first], a frame on its timeline: the
// decimator starts again from silence there, and the kind hears of it.
static void modem_skip_to(HaloModem* m, int64_t first) {
  if (first <= m->input_frames) return;
  m->input_frames = first;
  m->phase = (int)(first % m->decimation);
  m->kind_frames = first / m->decimation;
  memset(m->history, 0, sizeof(float) * (size_t)m->taps);
  m->history_at = 0;
  m->kind->gap(m->self, m->kind_frames, &m->emit);
}

// [frames] interleaved frames of [channels] channels, the first channel
// alone, through the decimator and on to the kind.
static void modem_run(HaloModem* m, const float* in, int frames, int channels) {
  modem_apply_controls(m);
  int out = 0;
  for (int i = 0; i < frames; i++) {
    m->history[m->history_at] = in[(size_t)i * channels];
    m->history_at = (m->history_at + 1) % m->taps;
    m->input_frames++;
    if (++m->phase < m->decimation) continue;
    m->phase = 0;
    double acc = 0;
    for (int k = 0; k < m->taps; k++) acc += m->coefficients[k] * m->history[(m->history_at + k) % m->taps];
    m->mono[out++] = (float)acc;
  }
  if (out > 0) m->kind->process(m->self, m->mono, out, m->kind_frames, &m->emit);
  m->kind_frames += out;
}

static void modem_post(HaloModem* m, int force) {
  uint64_t now = mono_ns();
  if (!force && now - m->posted_ns < MODEM_POST_INTERVAL_NS) return;
  ma_mutex_lock(&m->lock);
  int waiting = m->event_len > 0 || m->events_lost > 0;
  ma_mutex_unlock(&m->lock);
  if (!waiting && !force) return;
  m->posted_ns = now;
  halo_audio_post(m->port, m->token);
}

static ma_thread_result MA_THREADCALL modem_thread(void* data) {
  HaloModem* m = (HaloModem*)data;
  while (!ma_atomic_load_32(&m->stop)) {
    int64_t first, stamp_frame;
    double stamp_us;
    int n = tap_read(m->engine, m->tap_endpoint, m->frames, MODEM_READ_FRAMES, &first, &stamp_frame, &stamp_us);
    if (n < 0) {
      modem_append(m, "{\"t\":\"stopped\",\"why\":\"source\"}", strlen("{\"t\":\"stopped\",\"why\":\"source\"}"));
      modem_post(m, 1);
      break;
    }
    if (stamp_frame >= 0) {
      m->stamp_frame = stamp_frame;
      m->stamp_us = stamp_us;
      modem_settle_utc(m, real_us() - ((double)mono_ns() / 1000 - stamp_us) - (double)stamp_frame * 1e6 / HALO_AUDIO_ENGINE_RATE);
    }
    if (n == 0) {
      modem_apply_controls(m);
      modem_post(m, 0);
      ma_sleep(MODEM_IDLE_MS);
      continue;
    }
    modem_skip_to(m, first);
    modem_run(m, m->frames, n, m->channels);
    modem_post(m, 0);
  }
  return (ma_thread_result)0;
}

// --- The binding's side ---------------------------------------------------------------

HaloModem* halo_modem_open(HaloAudioEngine* engine, int32_t source, const char* kind, HaloAudioPort port, int64_t token, char* err, int err_len) {
  int channels = halo_audio_engine_channels(engine, source);
  if (channels < 0) {
    modem_set_error(err, err_len, "no such source");
    return NULL;
  }
  HaloModem* m = modem_create(kind, err, err_len);
  if (m == NULL) return NULL;
  m->engine = engine;
  m->channels = channels;
  m->port = port;
  m->token = token;
  m->tap = halo_audio_engine_add_tap(engine, source, MODEM_TAP_SECONDS);
  m->tap_endpoint = m->tap < 0 ? NULL : find_endpoint(engine, m->tap);
  if (m->tap_endpoint == NULL) {
    modem_set_error(err, err_len, "cannot tap the source");
    halo_modem_close(m);
    return NULL;
  }
  if (ma_thread_create(&m->thread, ma_thread_priority_normal, 0, modem_thread, m, NULL) != MA_SUCCESS) {
    modem_set_error(err, err_len, "cannot start the modem's thread");
    halo_modem_close(m);
    return NULL;
  }
  m->has_thread = 1;
  return m;
}

HaloModem* halo_modem_new(const char* kind, char* err, int err_len) { return modem_create(kind, err, err_len); }

int halo_modem_feed(HaloModem* m, const float* samples, int frames, int channels) {
  if (m->engine != NULL || m->iq_kind != NULL || frames < 0 || channels < 1 || channels > 2) return -1;
  while (frames > 0) {
    int n = frames < MODEM_READ_FRAMES ? frames : MODEM_READ_FRAMES;
    modem_run(m, samples, n, channels);
    samples += (size_t)n * channels;
    frames -= n;
  }
  return 0;
}

static int modem_post_control(HaloModem* m, const ModemControl* c) {
  ma_mutex_lock(&m->lock);
  int ok = m->control_count < MODEM_CONTROLS_MAX;
  if (ok) m->controls[m->control_count++] = *c;
  ma_mutex_unlock(&m->lock);
  return ok ? 0 : -1;
}

int halo_modem_set(HaloModem* m, const char* key, double value) {
  // Asked of the kind now, with a value that changes nothing, so an unknown
  // key answers here rather than vanishing on the thread.
  if (key == NULL || strlen(key) >= sizeof(((ModemControl*)0)->key)) return -1;
  ModemControl c;
  memset(&c, 0, sizeof c);
  c.type = MODEM_CONTROL_SET;
  snprintf(c.key, sizeof c.key, "%s", key);
  c.value = value;
  if ((m->iq_kind != NULL ? m->iq_kind->set(NULL, key, value) : m->kind->set(NULL, key, value)) != 0) return -1;
  return modem_post_control(m, &c) == 0 ? 0 : -2;
}

int halo_modem_hint(HaloModem* m, const char* words) {
  if ((m->iq_kind != NULL ? m->iq_kind->hint : m->kind->hint) == NULL) return -1;
  size_t n = words == NULL ? 0 : strlen(words);
  char* copy = (char*)malloc(n + 1);
  if (copy == NULL) return -1;
  memcpy(copy, words == NULL ? "" : words, n);
  copy[n] = '\0';
  ma_mutex_lock(&m->lock);
  free(m->hint);
  m->hint = copy;
  ma_mutex_unlock(&m->lock);
  return 0;
}

int64_t halo_modem_track(HaloModem* m, double audio_hz, double width_hz) {
  if (m->iq_kind != NULL) return -1;  // it finds its own
  ModemControl c;
  memset(&c, 0, sizeof c);
  c.type = MODEM_CONTROL_TRACK;
  c.stream = modem_new_stream_id(&m->emit);
  c.hz = audio_hz;
  c.width = width_hz;
  if (modem_post_control(m, &c) != 0) return -1;
  return c.stream;
}

int halo_modem_untrack(HaloModem* m, int64_t stream) {
  if (m->iq_kind != NULL) return -1;
  ModemControl c;
  memset(&c, 0, sizeof c);
  c.type = MODEM_CONTROL_UNTRACK;
  c.stream = stream;
  return modem_post_control(m, &c);
}

int halo_modem_take(HaloModem* m, char* out, int out_len) {
  if (out_len < 1) return 0;
  int written = 0;
  ma_mutex_lock(&m->lock);
  ma_uint32 lost = m->events_lost;
  if (lost > 0) {
    int n = snprintf(out, (size_t)out_len, "{\"t\":\"lost\",\"events\":%u}\n", lost);
    if (n > 0 && n < out_len) {
      written = n;
      m->events_lost = 0;
    }
  }
  size_t taken = 0;
  while (taken < m->event_len) {
    char* end = (char*)memchr(m->events + taken, '\n', m->event_len - taken);
    size_t len = (size_t)(end - (m->events + taken)) + 1;
    if (written + (int)len < out_len) {
      memcpy(out + written, m->events + taken, len);
      written += (int)len;
    } else if (written == 0) {
      m->events_lost++;  // a line longer than the whole buffer
    } else {
      break;
    }
    taken += len;
  }
  if (taken > 0 && taken < m->event_len) memmove(m->events, m->events + taken, m->event_len - taken);
  m->event_len -= taken;
  ma_mutex_unlock(&m->lock);
  out[written] = '\0';
  return written;
}

void halo_modem_close(HaloModem* m) {
  if (m == NULL) return;
  if (m->has_thread) {
    ma_atomic_store_32(&m->stop, 1);
    ma_thread_wait(&m->thread);
  }
  if (m->tap >= 0) halo_audio_engine_close_endpoint(m->engine, m->tap);
  if (m->iq_kind != NULL) m->iq_kind->destroy(m->self);
  else m->kind->destroy(m->self);
  ma_mutex_uninit(&m->lock);
  free(m->hint);
  free(m->iq_ring);
  free(m->iq_block);
  free(m->events);
  free(m->frames);
  free(m->mono);
  free(m->history);
  free(m->coefficients);
  free(m);
}

// --- IQ ------------------------------------------------------------------------------

#define MODEM_IQ_READ_FRAMES 16384
#define MODEM_IQ_RING_MAX (1 << 20)  // frames: a second at a megahertz; less of a faster stream

static HaloModem* modem_create_iq(const char* kind_id, char* err, int err_len) {
  const ModemIqKind* kind = modem_iq_kind(kind_id);
  if (kind == NULL) {
    modem_set_error(err, err_len, modem_kind(kind_id) != NULL ? "a modem that reads audio" : "no such modem");
    return NULL;
  }
  HaloModem* m = (HaloModem*)calloc(1, sizeof(HaloModem));
  if (m == NULL || ma_mutex_init(&m->lock) != MA_SUCCESS) {
    free(m);
    modem_set_error(err, err_len, "out of memory");
    return NULL;
  }
  m->iq_kind = kind;
  m->decimation = 1;
  m->input_rate = 1;
  m->tap = -1;
  m->next_stream = 1;
  m->stamp_frame = -1;
  m->iq_seen = -1;
  m->emit.modem = m;
  m->emit.frame_scale = 1;
  m->iq_block = (float*)calloc((size_t)MODEM_IQ_READ_FRAMES * 2, sizeof(float));
  m->self = m->iq_block == NULL ? NULL : kind->create();
  if (m->self == NULL) {
    ma_mutex_uninit(&m->lock);
    free(m->iq_block);
    free(m);
    modem_set_error(err, err_len, "out of memory");
    return NULL;
  }
  return m;
}

// The kind told of a new rate or centre, and the input's rate with it.
static void modem_iq_retune(HaloModem* m, int rate, double center_hz, int64_t first) {
  m->input_rate = rate;
  m->stamp_frame = -1;
  m->iq_kind->retune(m->self, rate, center_hz, first, &m->emit);
}

static ma_thread_result MA_THREADCALL modem_iq_thread(void* data) {
  HaloModem* m = (HaloModem*)data;
  while (!ma_atomic_load_32(&m->stop)) {
    modem_apply_controls(m);
    ma_mutex_lock(&m->lock);
    int generation = m->iq_generation, rate = m->iq_rate;
    double center = m->iq_center;
    int64_t start = m->iq_start, written = m->iq_written;
    if (generation != m->iq_seen && m->iq_read < start) m->iq_read = start;
    int64_t first = m->iq_read;
    // Fell behind by more than the ring holds: what was overwritten is lost.
    if (written - first > m->iq_capacity) first = written - m->iq_capacity;
    int n = (int)(written - first < MODEM_IQ_READ_FRAMES ? written - first : MODEM_IQ_READ_FRAMES);
    for (int i = 0; i < n; i++) {
      int at = (int)((first + i) % m->iq_capacity);
      m->iq_block[2 * i] = m->iq_ring[2 * at];
      m->iq_block[2 * i + 1] = m->iq_ring[2 * at + 1];
    }
    int64_t stamp_frame = written;
    double stamp_us = m->iq_stamp_us;
    ma_mutex_unlock(&m->lock);
    if (generation != m->iq_seen && rate > 0) {
      m->iq_seen = generation;
      modem_iq_retune(m, rate, center, first);
    } else if (first > m->iq_read) {
      m->iq_kind->gap(m->self, first, &m->emit);
    }
    if (rate > 0) {
      m->stamp_frame = stamp_frame;
      m->stamp_us = stamp_us;
    }
    if (n == 0) {
      modem_post(m, 0);
      ma_sleep(MODEM_IDLE_MS);
      continue;
    }
    m->iq_kind->process(m->self, m->iq_block, n, first, &m->emit);
    m->iq_read = first + n;
    modem_post(m, 0);
  }
  return (ma_thread_result)0;
}

HaloModem* halo_modem_open_iq(const char* kind, HaloAudioPort port, int64_t token, char* err, int err_len) {
  HaloModem* m = modem_create_iq(kind, err, err_len);
  if (m == NULL) return NULL;
  m->port = port;
  m->token = token;
  if (ma_thread_create(&m->thread, ma_thread_priority_normal, 0, modem_iq_thread, m, NULL) != MA_SUCCESS) {
    modem_set_error(err, err_len, "cannot start the modem's thread");
    halo_modem_close(m);
    return NULL;
  }
  m->has_thread = 1;
  return m;
}

HaloModem* halo_modem_new_iq(const char* kind, char* err, int err_len) { return modem_create_iq(kind, err, err_len); }

int halo_modem_write_iq(HaloModem* m, const float* iq, int frames, int rate, double center_hz) {
  if (m->iq_kind == NULL || !m->has_thread || frames < 0 || rate <= 0) return -1;
  ma_mutex_lock(&m->lock);
  if (rate != m->iq_rate || center_hz != m->iq_center) {
    // What is waiting was taken somewhere else: the reader starts afresh here.
    int capacity = rate < MODEM_IQ_RING_MAX ? rate : MODEM_IQ_RING_MAX;
    if (capacity != m->iq_capacity) {
      float* ring = (float*)realloc(m->iq_ring, sizeof(float) * 2 * (size_t)capacity);
      if (ring == NULL) {
        ma_mutex_unlock(&m->lock);
        return -2;
      }
      m->iq_ring = ring;
      m->iq_capacity = capacity;
    }
    m->iq_rate = rate;
    m->iq_center = center_hz;
    m->iq_start = m->iq_written;
    m->iq_generation++;
  }
  for (int i = 0; i < frames; i++) {
    int at = (int)((m->iq_written + i) % m->iq_capacity);
    m->iq_ring[2 * at] = iq[2 * i];
    m->iq_ring[2 * at + 1] = iq[2 * i + 1];
  }
  m->iq_written += frames;
  m->iq_stamp_us = (double)mono_ns() / 1000.0;
  ma_mutex_unlock(&m->lock);
  return 0;
}

int halo_modem_feed_iq(HaloModem* m, const float* iq, int frames, int rate, double center_hz) {
  if (m->iq_kind == NULL || m->has_thread || frames < 0 || rate <= 0) return -1;
  modem_apply_controls(m);
  if (rate != m->iq_rate || center_hz != m->iq_center) {
    m->iq_rate = rate;
    m->iq_center = center_hz;
    modem_iq_retune(m, rate, center_hz, m->iq_read);
  }
  while (frames > 0) {
    int n = frames < MODEM_IQ_READ_FRAMES ? frames : MODEM_IQ_READ_FRAMES;
    m->iq_kind->process(m->self, iq, n, m->iq_read, &m->emit);
    m->iq_read += n;
    iq += (size_t)n * 2;
    frames -= n;
  }
  return 0;
}
