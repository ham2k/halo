// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The RTTY modem (docs/design/modems.md § RTTY): amateur radio's own, 45.45
// baud at a 170 Hz shift, in ITA2 with the US figures. Part of
// halo_modem.c's translation unit.
//
// Each stream is one station: its mark tone, and its space 170 Hz above it,
// or below it when the sideband reverses them. Each tone is mixed to
// baseband and low-passed; their envelopes, each over its own peak so a
// tone that fades is not read as the other, give a mark or a space every
// sample. A character starts at a space after half a bit of mark; each of
// its bits is read over the middle half of the bit, and a mark where its
// stop bit is says the framing held, so long as each bit's tone was there
// at all: noise read as keying, once a station stops, frames now and then.
// Text is said once three characters in a row framed with the signal clear
// of the noise, and from then on as each frames.
//
// The search, when asked for, finds pairs of tones 170 Hz apart with a
// valley between them, between 300 and 2900 Hz, and opens a stream on each.

#define RTTY_RATE 8000
#define RTTY_BIT (RTTY_RATE / 45.45)  // samples
#define RTTY_SHIFT_HZ 170.0
#define RTTY_WIDTH_HZ 250.0  // the two tones and their keying's sidebands
#define RTTY_MAX_STREAMS 8
#define RTTY_FILTER_STAGES 2   // a 4th-order Butterworth: the other tone 50 dB down
#define RTTY_FILTER_HZ 40.0
#define RTTY_PEAK_ATTACK 0.02  // a tone's peak rises in a few ms
#define RTTY_PEAK_DECAY 0.999913  // and halves in a second without it
#define RTTY_PRESENT 0.4  // a bit's keyed tone, over its peak: less, and the station has gone
#define RTTY_LEVEL_SMOOTHING 0.05  // per bit: the figures follow the last few characters
#define RTTY_MIN_SNR_DB 8.0  // below it nothing is said: noise read as keying gets 3 to 5 dB
#define RTTY_LOCK_CHARS 3
#define RTTY_LOCK_MARGIN 0.4  // each bit's tones' contrast, to count towards a lock: 2.3 to 1
#define RTTY_HELD 8
#define RTTY_FAILS 4  // framing errors in a row: the station has gone
#define RTTY_LOCK_HOLD (5 * RTTY_RATE)  // samples with no character: acquiring again
#define RTTY_FOUND_DROP (15 * RTTY_RATE)  // and a found stream is lost
#define RTTY_REPORT_EVERY (2 * RTTY_RATE)
#define RTTY_SEARCH_LOW_HZ 300.0
#define RTTY_SEARCH_STEP_HZ 10.0
#define RTTY_SEARCH_BINS 261  // to 2900 Hz
#define RTTY_SEARCH_WINDOW 512  // 64 ms, about 16 Hz apart
#define RTTY_SEARCH_WINDOWS 8  // averaged over half a second
#define RTTY_SEARCH_EVERY 2000  // samples: 250 ms
#define RTTY_SEARCH_RISE_DB 12.0  // each tone, above the median bin
#define RTTY_SEARCH_VALLEY_DB 6.0  // each tone, above the point between them
#define RTTY_SEARCH_PAIRING_HZ 20.0  // off the shift, still one station
#define RTTY_SEARCH_SEPARATION_HZ 50.0

#define RTTY_FIGS 27
#define RTTY_LTRS 31
#define RTTY_SPACE 4

// ITA2 by code, its first bit the lowest; 0 for none.
static const char g_rtty_letters[32] = {0,   'E', '\n', 'A', ' ', 'S', 'I', 'U', '\r', 'D', 'R', 'J', 'N', 'F', 'C', 'K',
                                        'T', 'Z', 'L',  'W', 'H', 'Y', 'P', 'Q', 'O',  'B', 'G', 0,   'M', 'X', 'V', 0};
// The US figures: a bell where ITA2 has an apostrophe, which comes at J.
static const char g_rtty_figures[32] = {0,   '3', '\n', '-', ' ', 0,   '8', '7', '\r', '$', '4', '\'', ',', '!', ':', '(',
                                        '5', '"', ')',  '2', '#', '6', '0', '1', '9',  '?', '&', 0,    '.', '/', ';', 0};

typedef struct {
  int code;
  int64_t frame;
  double confidence;
} RttyChar;

typedef struct {
  int used;
  int64_t id;
  int found;  // opened by the search, not tracked
  double mark_hz;
  double mark_phase, mark_step;
  double space_phase, space_step;
  double mark_i[RTTY_FILTER_STAGES][2], mark_q[RTTY_FILTER_STAGES][2];
  double space_i[RTTY_FILTER_STAGES][2], space_q[RTTY_FILTER_STAGES][2];
  double mark_peak, space_peak;
  // A character: -1 between them, else the bit being read, [at] samples
  // after its start bit began.
  int bit;
  int at;
  int mark_run;  // samples of mark before a start bit, between characters
  double sum_d, sum_mark, sum_space;
  int sum_n;
  int code;
  double margin;  // the least clear of its bits, start and stop bits too
  int absent;     // a bit whose keyed tone was not there
  int64_t char_frame;
  double signal_power, noise_power;
  int bits_heard;
  int figures;
  int line_start;
  RttyChar held[RTTY_HELD];
  int held_count;
  int framed;  // characters framed in a row
  int fails;   // and not
  int state;
  int64_t samples;
  int64_t last_char;
  int64_t last_report;
  double min_snr_db;  // below it nothing is said
} RttyStream;

typedef struct {
  RttyStream streams[RTTY_MAX_STREAMS];
  int reverse;
  int found_max;
  double min_snr_db;
  ModemLowpass filter;
  int window_from[7], window_to[7];  // each bit's middle half, in samples from the start bit's edge
  float window[RTTY_SEARCH_WINDOWS * RTTY_SEARCH_WINDOW];  // the last half second, a ring
  int window_at;
  int64_t window_filled;
  int since_search;
  double smoothed[RTTY_SEARCH_BINS];
  float hann[RTTY_SEARCH_WINDOW];
} Rtty;

static double rtty_clamp(double v, double lo, double hi) { return v < lo ? lo : v > hi ? hi : v; }

static double rtty_snr(const RttyStream* st) {
  return st->bits_heard >= 8 ? 10 * log10((st->signal_power + 1e-20) / (st->noise_power + 1e-20)) : NAN;
}

// What a tone's envelope is read over: its peak, so selective fading does
// not tip every bit to the stronger tone, but never less than a quarter of
// the stronger's, so the idle tone's noise does not read as keying.
static double rtty_reference(const RttyStream* st, double peak) {
  double floor = 0.25 * (st->mark_peak > st->space_peak ? st->mark_peak : st->space_peak) + 1e-12;
  return peak > floor ? peak : floor;
}

static void rtty_report(RttyStream* st, ModemEmit* emit) {
  modem_emit_stream(emit, st->id, st->state, st->mark_hz, RTTY_WIDTH_HZ, st->state == MODEM_STREAM_LOCKED ? rtty_snr(st) : NAN, NAN);
  st->last_report = st->samples;
}

static void rtty_tune(Rtty* rtty, RttyStream* st, double mark_hz) {
  st->mark_hz = rtty_clamp(mark_hz, 100.0 + RTTY_SHIFT_HZ, RTTY_RATE * 0.45 - RTTY_SHIFT_HZ);
  double space_hz = st->mark_hz + (rtty->reverse ? -RTTY_SHIFT_HZ : RTTY_SHIFT_HZ);
  st->mark_step = 2 * MODEM_PI * st->mark_hz / RTTY_RATE;
  st->space_step = 2 * MODEM_PI * space_hz / RTTY_RATE;
}

static void rtty_open(Rtty* rtty, RttyStream* st, int64_t id, double mark_hz, int found) {
  memset(st, 0, sizeof *st);
  st->used = 1;
  st->id = id;
  st->found = found;
  st->bit = -1;
  st->line_start = 1;
  st->state = MODEM_STREAM_ACQUIRING;
  st->min_snr_db = rtty->min_snr_db;
  rtty_tune(rtty, st, mark_hz);
}

static void rtty_close(RttyStream* st, ModemEmit* emit) {
  st->state = MODEM_STREAM_LOST;
  rtty_report(st, emit);
  st->used = 0;
}

static void rtty_search_restart(Rtty* rtty) {
  rtty->window_at = 0;
  rtty->window_filled = 0;
  rtty->since_search = 0;
  memset(rtty->smoothed, 0, sizeof rtty->smoothed);
}

static void* rtty_create(void) {
  Rtty* rtty = (Rtty*)calloc(1, sizeof(Rtty));
  if (rtty == NULL) return NULL;
  rtty->min_snr_db = RTTY_MIN_SNR_DB;
  modem_lowpass(&rtty->filter, RTTY_FILTER_STAGES, RTTY_FILTER_HZ, RTTY_RATE);
  for (int b = 0; b < 7; b++) {
    rtty->window_from[b] = (int)((b + 0.25) * RTTY_BIT);
    rtty->window_to[b] = (int)((b + 0.75) * RTTY_BIT);
  }
  for (int i = 0; i < RTTY_SEARCH_WINDOW; i++) rtty->hann[i] = (float)(0.5 - 0.5 * cos(2 * MODEM_PI * i / (RTTY_SEARCH_WINDOW - 1)));
  return rtty;
}

static void rtty_destroy(void* self) { free(self); }

static int rtty_set(void* self, const char* key, double value) {
  Rtty* rtty = (Rtty*)self;
  if (strcmp(key, "reverse") == 0) {
    if (rtty == NULL) return 0;
    rtty->reverse = value != 0;
    for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
      if (rtty->streams[i].used) rtty_tune(rtty, &rtty->streams[i], rtty->streams[i].mark_hz);
    }
    return 0;
  }
  if (strcmp(key, "search") == 0) {
    if (rtty == NULL) return 0;
    int was = rtty->found_max;
    rtty->found_max = (int)rtty_clamp(value, 0, RTTY_MAX_STREAMS);
    // The window stops filling while the search is off: started again, it
    // would read what was heard when it last ran as if it were now.
    if (was == 0 && rtty->found_max > 0) rtty_search_restart(rtty);
    return 0;
  }
  // The least SNR anything is said at; 0, the kind's own.
  if (strcmp(key, "min_snr") == 0) {
    if (rtty == NULL) return 0;
    rtty->min_snr_db = value > 0 ? rtty_clamp(value, 3, 40) : RTTY_MIN_SNR_DB;
    for (int i = 0; i < RTTY_MAX_STREAMS; i++) rtty->streams[i].min_snr_db = rtty->min_snr_db;
    return 0;
  }
  return -1;
}

static void rtty_track(void* self, int64_t stream, double hz, double width, ModemEmit* emit) {
  (void)width;
  Rtty* rtty = (Rtty*)self;
  for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
    if (rtty->streams[i].used) continue;
    rtty_open(rtty, &rtty->streams[i], stream, hz, 0);
    rtty_report(&rtty->streams[i], emit);
    return;
  }
  // No room: lost from the start, so the caller hears what became of it.
  modem_emit_stream(emit, stream, MODEM_STREAM_LOST, hz, RTTY_WIDTH_HZ, NAN, NAN);
}

static void rtty_untrack(void* self, int64_t stream, ModemEmit* emit) {
  Rtty* rtty = (Rtty*)self;
  for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
    if (rtty->streams[i].used && rtty->streams[i].id == stream) rtty_close(&rtty->streams[i], emit);
  }
}

// A character through the shift it is in. LTRS and FIGS say nothing; a
// space is a word's end and shifts back to letters, as the US machines did,
// so a lost LTRS costs a word rather than the rest of the over. A carriage
// return says nothing, and line feeds in a row say one.
static void rtty_say(RttyStream* st, const RttyChar* c, ModemEmit* emit) {
  if (c->code == RTTY_LTRS || c->code == RTTY_FIGS) {
    st->figures = c->code == RTTY_FIGS;
    return;
  }
  char ch = (st->figures ? g_rtty_figures : g_rtty_letters)[c->code];
  if (c->code == RTTY_SPACE) st->figures = 0;
  if (ch == 0 || ch == '\r') return;
  if (ch == '\n') {
    if (st->line_start) return;
    st->line_start = 1;
  } else {
    st->line_start = 0;
  }
  char text[2] = {ch, 0};
  modem_emit_text(emit, st->id, text, 1, c->frame, rtty_snr(st), c->confidence, NAN, -1);
}

static void rtty_lose_lock(RttyStream* st, ModemEmit* emit) {
  st->held_count = 0;
  st->framed = 0;
  if (st->state != MODEM_STREAM_LOCKED) return;
  st->state = MODEM_STREAM_ACQUIRING;
  rtty_report(st, emit);
}

// A character's stop bit read: [framed] when it was a mark.
static void rtty_end_character(RttyStream* st, int framed, ModemEmit* emit) {
  double snr = rtty_snr(st);
  if (!framed || !(snr >= st->min_snr_db)) {
    st->framed = 0;
    if (st->state != MODEM_STREAM_LOCKED) st->held_count = 0;
    else if (++st->fails >= RTTY_FAILS) rtty_lose_lock(st, emit);
    return;
  }
  st->fails = 0;
  double level = rtty_clamp((snr - RTTY_MIN_SNR_DB) / 12, 0, 1);
  RttyChar c = {st->code, st->char_frame, rtty_clamp(st->margin, 0, 1) * (0.6 + 0.4 * level)};
  st->last_char = st->samples;
  if (st->state == MODEM_STREAM_LOCKED) {
    rtty_say(st, &c, emit);
    return;
  }
  // Noise framing as the station keys up, its last bits the station's
  // mark, is a character before the first; its first bits are muddy.
  // Locked, a muddy character is still the station's, read as well as it
  // can be.
  if (st->margin < RTTY_LOCK_MARGIN) {
    st->framed = 0;
    st->held_count = 0;
    return;
  }
  if (st->held_count == RTTY_HELD) {
    memmove(st->held, st->held + 1, sizeof(RttyChar) * (RTTY_HELD - 1));
    st->held_count--;
  }
  st->held[st->held_count++] = c;
  if (++st->framed < RTTY_LOCK_CHARS) return;
  st->state = MODEM_STREAM_LOCKED;
  rtty_report(st, emit);
  for (int i = 0; i < st->held_count; i++) rtty_say(st, &st->held[i], emit);
  st->held_count = 0;
}

// Bit [st->bit] read over its middle half.
static void rtty_end_bit(RttyStream* st, ModemEmit* emit) {
  double d = st->sum_d / st->sum_n;
  double mark = st->sum_mark / st->sum_n, space = st->sum_space / st->sum_n;
  int is_mark = d > 0;
  // The tone keyed is the signal; the other, in its own filter, the noise.
  double on = is_mark ? mark : space, off = is_mark ? space : mark;
  st->signal_power += RTTY_LEVEL_SMOOTHING * (on * on - st->signal_power);
  st->noise_power += RTTY_LEVEL_SMOOTHING * (off * off - st->noise_power);
  if (st->bits_heard < 8) {
    // The first bits set the levels rather than nudge them up from zero.
    st->signal_power = st->bits_heard == 0 ? on * on : (st->signal_power * st->bits_heard + on * on) / (st->bits_heard + 1);
    st->noise_power = st->bits_heard == 0 ? off * off : (st->noise_power * st->bits_heard + off * off) / (st->bits_heard + 1);
  }
  st->bits_heard++;
  double contrast = (on - off) / (on + off + 1e-20);
  if (contrast < st->margin) st->margin = contrast;
  if (on < RTTY_PRESENT * rtty_reference(st, is_mark ? st->mark_peak : st->space_peak)) st->absent = 1;
  st->sum_d = st->sum_mark = st->sum_space = 0;
  st->sum_n = 0;
  if (st->bit == 0) {
    if (is_mark || st->absent) {
      // No start bit after all: a dip in the mark, or in the noise.
      st->bit = -1;
      st->mark_run = 0;
      return;
    }
  } else if (st->bit <= 5) {
    if (is_mark) st->code |= 1 << (st->bit - 1);
  } else {
    rtty_end_character(st, is_mark && !st->absent, emit);
    st->bit = -1;
    // The stop bit's mark, for the next start bit: half a stop bit is left.
    st->mark_run = is_mark ? (int)RTTY_BIT : 0;
    return;
  }
  st->bit++;
}

// One sample, mark and space each their tone's envelope, ending at [frame].
static void rtty_sample(Rtty* rtty, RttyStream* st, double mark, double space, int64_t frame, ModemEmit* emit) {
  st->samples++;
  st->mark_peak = mark > st->mark_peak ? st->mark_peak + RTTY_PEAK_ATTACK * (mark - st->mark_peak) : st->mark_peak * RTTY_PEAK_DECAY;
  st->space_peak = space > st->space_peak ? st->space_peak + RTTY_PEAK_ATTACK * (space - st->space_peak) : st->space_peak * RTTY_PEAK_DECAY;
  double d = mark / rtty_reference(st, st->mark_peak) - space / rtty_reference(st, st->space_peak);

  if (st->bit < 0) {
    if (d > 0) {
      if (st->mark_run < RTTY_BIT) st->mark_run++;
    } else if (st->mark_run >= RTTY_BIT / 2) {
      st->bit = 0;
      st->at = 0;
      st->code = 0;
      st->margin = INFINITY;
      st->absent = 0;
      st->char_frame = frame;
    } else {
      st->mark_run = 0;
    }
  } else {
    st->at++;
    if (st->at >= rtty->window_from[st->bit]) {
      st->sum_d += d;
      st->sum_mark += mark;
      st->sum_space += space;
      st->sum_n++;
    }
    if (st->at >= rtty->window_to[st->bit]) rtty_end_bit(st, emit);
  }

  if (st->state == MODEM_STREAM_LOCKED) {
    if (st->samples - st->last_char > RTTY_LOCK_HOLD) rtty_lose_lock(st, emit);
    else if (st->samples - st->last_report >= RTTY_REPORT_EVERY) rtty_report(st, emit);
  }
  if (st->found && st->samples - st->last_char > RTTY_FOUND_DROP) rtty_close(st, emit);
}

static int rtty_compare_double(const void* a, const void* b) {
  double x = *(const double*)a, y = *(const double*)b;
  return x < y ? -1 : x > y ? 1 : 0;
}

static void rtty_search(Rtty* rtty, ModemEmit* emit) {
  const int ring = RTTY_SEARCH_WINDOWS * RTTY_SEARCH_WINDOW;
  for (int b = 0; b < RTTY_SEARCH_BINS; b++) {
    double hz = RTTY_SEARCH_LOW_HZ + b * RTTY_SEARCH_STEP_HZ;
    double sum = 0;
    for (int w = 0; w < RTTY_SEARCH_WINDOWS; w++) {
      sum += modem_goertzel(rtty->window, ring, rtty->window_at + w * RTTY_SEARCH_WINDOW, rtty->hann, RTTY_SEARCH_WINDOW, hz, RTTY_RATE);
    }
    rtty->smoothed[b] = 0.5 * rtty->smoothed[b] + 0.5 * sum / RTTY_SEARCH_WINDOWS;
  }
  double sorted[RTTY_SEARCH_BINS];
  memcpy(sorted, rtty->smoothed, sizeof sorted);
  qsort(sorted, RTTY_SEARCH_BINS, sizeof(double), rtty_compare_double);
  double median = sorted[RTTY_SEARCH_BINS / 2] + 1e-30;

  // The tones that stand clear.
  double tone_hz[RTTY_SEARCH_BINS], tone_db[RTTY_SEARCH_BINS];
  int tones = 0;
  for (int b = 1; b < RTTY_SEARCH_BINS - 1; b++) {
    double s = rtty->smoothed[b];
    if (s <= rtty->smoothed[b - 1] || s < rtty->smoothed[b + 1]) continue;
    double db = 10 * log10(s / median);
    if (db < RTTY_SEARCH_RISE_DB) continue;
    // Between the bins: the parabola through the peak and its neighbours, in dB.
    double l = 10 * log10(rtty->smoothed[b - 1] + 1e-30), c = 10 * log10(s), r = 10 * log10(rtty->smoothed[b + 1] + 1e-30);
    double denominator = l - 2 * c + r;
    double offset = denominator < 0 ? rtty_clamp(0.5 * (l - r) / denominator, -0.5, 0.5) : 0;
    tone_hz[tones] = RTTY_SEARCH_LOW_HZ + (b + offset) * RTTY_SEARCH_STEP_HZ;
    tone_db[tones] = db;
    tones++;
  }

  // A station is two tones a shift apart, with a valley between them: a
  // passband's noise, or one wide signal, has none.
  double pair_mark[RTTY_SEARCH_BINS], pair_db[RTTY_SEARCH_BINS];
  int pairs = 0;
  for (int p = 0; p < tones; p++) {
    int partner = -1;
    for (int q = 0; q < tones; q++) {
      double off = fabs(tone_hz[q] - tone_hz[p] - RTTY_SHIFT_HZ);
      if (off < RTTY_SEARCH_PAIRING_HZ && (partner < 0 || off < fabs(tone_hz[partner] - tone_hz[p] - RTTY_SHIFT_HZ))) partner = q;
    }
    if (partner < 0) continue;
    int middle = (int)lround((tone_hz[p] + RTTY_SHIFT_HZ / 2 - RTTY_SEARCH_LOW_HZ) / RTTY_SEARCH_STEP_HZ);
    double valley = 10 * log10(rtty->smoothed[middle] / median + 1e-30);
    double weaker = tone_db[p] < tone_db[partner] ? tone_db[p] : tone_db[partner];
    if (weaker - valley < RTTY_SEARCH_VALLEY_DB) continue;
    double low = (tone_hz[p] + tone_hz[partner] - RTTY_SHIFT_HZ) / 2;
    double mark = rtty->reverse ? low + RTTY_SHIFT_HZ : low;
    // Two marks nearer than a claim reaches are read through each other's
    // filters: one station there, the stronger.
    int weaker_here = 0;
    for (int q = 0; q < pairs; q++) {
      if (pair_db[q] == -INFINITY || fabs(pair_mark[q] - mark) >= RTTY_SEARCH_SEPARATION_HZ) continue;
      if (pair_db[q] >= weaker) weaker_here = 1;
      else pair_db[q] = -INFINITY;
    }
    if (weaker_here) continue;
    int at = pairs++;
    while (at > 0 && pair_db[at - 1] < weaker) {
      pair_mark[at] = pair_mark[at - 1];
      pair_db[at] = pair_db[at - 1];
      at--;
    }
    pair_mark[at] = mark;
    pair_db[at] = weaker;
  }
  int kept = 0;
  for (int p = 0; p < pairs; p++) {
    if (pair_db[p] == -INFINITY) continue;
    pair_mark[kept] = pair_mark[p];
    pair_db[kept++] = pair_db[p];
  }
  pairs = kept;

  // Each stream claims the station nearest it, and the nearest stream wins
  // one two reach: a found one follows its station as it drifts, a tracked
  // one stays put. A station no stream claims opens one.
  int claimed[RTTY_SEARCH_BINS];
  for (int p = 0; p < pairs; p++) claimed[p] = -1;
  for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
    RttyStream* st = &rtty->streams[i];
    if (!st->used) continue;
    int nearest = -1;
    for (int p = 0; p < pairs; p++) {
      double d = fabs(st->mark_hz - pair_mark[p]);
      if (d < RTTY_SEARCH_SEPARATION_HZ && (nearest < 0 || d < fabs(st->mark_hz - pair_mark[nearest]))) nearest = p;
    }
    if (nearest < 0) continue;
    int other = claimed[nearest];
    if (other < 0 || fabs(st->mark_hz - pair_mark[nearest]) < fabs(rtty->streams[other].mark_hz - pair_mark[nearest])) claimed[nearest] = i;
  }
  for (int p = 0; p < pairs; p++) {
    if (claimed[p] < 0) continue;
    RttyStream* st = &rtty->streams[claimed[p]];
    if (!st->found) continue;
    double was = st->mark_hz;
    rtty_tune(rtty, st, st->mark_hz + 0.5 * (pair_mark[p] - st->mark_hz));
    if (fabs(st->mark_hz - was) >= 1) rtty_report(st, emit);
  }
  for (int p = 0; p < pairs; p++) {
    if (claimed[p] >= 0) continue;
    int found = 0;
    RttyStream* free_slot = NULL;
    for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
      if (rtty->streams[i].used && rtty->streams[i].found) found++;
      if (!rtty->streams[i].used && free_slot == NULL) free_slot = &rtty->streams[i];
    }
    if (found >= rtty->found_max || free_slot == NULL) break;
    rtty_open(rtty, free_slot, modem_new_stream_id(emit), pair_mark[p], 1);
    rtty_report(free_slot, emit);
  }
}

static void rtty_process(void* self, const float* x, int n, int64_t first, ModemEmit* emit) {
  Rtty* rtty = (Rtty*)self;
  // A search turned down drops the streams past its new number.
  int found = 0;
  for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
    RttyStream* st = &rtty->streams[i];
    if (st->used && st->found && ++found > rtty->found_max) rtty_close(st, emit);
  }
  for (int k = 0; k < n; k++) {
    double s = x[k];
    for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
      RttyStream* st = &rtty->streams[i];
      if (!st->used) continue;
      double mi = modem_lowpass_run(&rtty->filter, st->mark_i, s * cos(st->mark_phase));
      double mq = modem_lowpass_run(&rtty->filter, st->mark_q, -s * sin(st->mark_phase));
      double si = modem_lowpass_run(&rtty->filter, st->space_i, s * cos(st->space_phase));
      double sq = modem_lowpass_run(&rtty->filter, st->space_q, -s * sin(st->space_phase));
      st->mark_phase += st->mark_step;
      if (st->mark_phase > 2 * MODEM_PI) st->mark_phase -= 2 * MODEM_PI;
      st->space_phase += st->space_step;
      if (st->space_phase > 2 * MODEM_PI) st->space_phase -= 2 * MODEM_PI;
      // Twice the baseband's magnitude: the tone's own amplitude.
      rtty_sample(rtty, st, 2 * sqrt(mi * mi + mq * mq), 2 * sqrt(si * si + sq * sq), first + k + 1, emit);
    }
    if (rtty->found_max > 0) {
      rtty->window[rtty->window_at] = (float)s;
      rtty->window_at = (rtty->window_at + 1) % (RTTY_SEARCH_WINDOWS * RTTY_SEARCH_WINDOW);
      rtty->window_filled++;
      if (++rtty->since_search >= RTTY_SEARCH_EVERY && rtty->window_filled >= RTTY_SEARCH_WINDOWS * RTTY_SEARCH_WINDOW) {
        rtty->since_search = 0;
        rtty_search(rtty, emit);
      }
    }
  }
}

// Lost frames: the character being read is lost with them, and what was
// held to lock on; the shift, levels and lock stay, for the same station is
// most likely still there. The search's window starts again.
static void rtty_gap(void* self, int64_t first, ModemEmit* emit) {
  (void)first;
  (void)emit;
  Rtty* rtty = (Rtty*)self;
  for (int i = 0; i < RTTY_MAX_STREAMS; i++) {
    RttyStream* st = &rtty->streams[i];
    if (!st->used) continue;
    memset(st->mark_i, 0, sizeof st->mark_i);
    memset(st->mark_q, 0, sizeof st->mark_q);
    memset(st->space_i, 0, sizeof st->space_i);
    memset(st->space_q, 0, sizeof st->space_q);
    st->bit = -1;
    st->mark_run = 0;
    st->sum_d = st->sum_mark = st->sum_space = 0;
    st->sum_n = 0;
    st->held_count = 0;
    st->framed = 0;
  }
  rtty_search_restart(rtty);
}

static const ModemKind g_modem_rtty = {
    "rtty", RTTY_RATE, rtty_create, rtty_destroy, rtty_set, rtty_track, rtty_untrack, rtty_process, rtty_gap,
};
