// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// FT8 and FT4 (docs/design/modems.md § FT8 and FT4), on Karlis Goba's
// ft8_lib (ft8_lib/PATCH.md). Part of halo_modem.c's translation unit.
//
// A slot's audio is gathered from its UTC boundary, as the tap's stamps
// place it, and decoded once the slot's waterfall is full: ft8_lib finds the
// candidates and decodes them; each decode is made again as the signal it
// was, fitted to the audio, and taken out of it, and what is left is decoded
// again, so a station under a louder one is read on a later pass.
//
// No stream: a decode is a message, said whole once its slot is read.

// The library's fmtmsg() shares its name with POSIX's (fmtmsg.h), which a
// build importing the system as modules, as Xcode's does, has declared.
#define fmtmsg ftx_fmtmsg
#include "ft8_lib/ft8/debug.h"  // first, with no LOG_LEVEL: the library logs nothing
#undef LOG_LEVEL
#include "ft8_lib/ft8/constants.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/crc.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/ldpc.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/text.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/message.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/encode.c"
#undef LOG_LEVEL
#include "ft8_lib/ft8/decode.c"
#undef LOG_LEVEL
#include "ft8_lib/fft/kiss_fft.c"
#undef LOG_LEVEL
#include "ft8_lib/fft/kiss_fftr.c"
#undef LOG_LEVEL
#include "ft8_lib/common/monitor.c"
#undef LOG_LEVEL

#if defined(_MSC_VER)
#define FTX_THREAD_LOCAL __declspec(thread)
#else
#define FTX_THREAD_LOCAL _Thread_local
#endif

#define FTX_RATE 12000
#define FTX_START_S 0.5          // a transmission starts half a second into its slot
#define FTX_MIN_HZ 100.0
#define FTX_MAX_HZ 3200.0
#define FTX_PASSES 3
#define FTX_CANDIDATES 200
#define FTX_MIN_SCORE 10
#define FTX_LDPC_ITERATIONS 25
#define FTX_DECODES_MAX 120
#define FTX_HASHES 256
#define FTX_HASH_SLOTS 40        // slots a hashed call is kept without being heard
#define FTX_HEARD_ENOUGH 0.5     // of a slot, for one cut short to be worth reading
#define FTX_RESYNC_SAMPLES 240   // 20 ms off the clock before the slot's place is taken again
#define FTX_SNR_HZ 2500.0        // the bandwidth SNR is given in, as WSJT-X gives it

// --- Callsign hashes ------------------------------------------------------------------
//
// A message may name a call by its hash alone; it reads as the call once the
// call was heard whole. ft8_lib asks through functions with no context, so
// the table in use is the decoding thread's.

typedef struct {
  char call[12];
  uint32_t hash;  // slots since heard << 24 | its 22-bit hash
} FtxHash;

typedef struct {
  FtxHash entries[FTX_HASHES];
} FtxHashes;

static FTX_THREAD_LOCAL FtxHashes* g_ftx_hashes;

// Puts [call] in [t] with [value]'s age and hash, or renews it there.
static void ftx_hash_put(FtxHashes* t, const char* call, uint32_t value) {
  uint32_t hash = value & 0x3FFFFFu;
  int at = (int)((((hash >> 12) & 0x3FFu) * 23) % FTX_HASHES);
  for (int tries = 0; tries < FTX_HASHES; tries++, at = (at + 1) % FTX_HASHES) {
    FtxHash* e = &t->entries[at];
    if (e->call[0] == '\0') {
      snprintf(e->call, sizeof e->call, "%s", call);
      e->hash = value;
      return;
    }
    if ((e->hash & 0x3FFFFFu) == hash && strcmp(e->call, call) == 0) {
      e->hash = value;
      return;
    }
  }
}

static void ftx_hash_save(const char* call, uint32_t hash) {
  if (g_ftx_hashes != NULL) ftx_hash_put(g_ftx_hashes, call, hash & 0x3FFFFFu);
}

static bool ftx_hash_lookup(ftx_callsign_hash_type_t type, uint32_t hash, char* call) {
  FtxHashes* t = g_ftx_hashes;
  call[0] = '\0';
  if (t == NULL) return false;
  int shift = type == FTX_CALLSIGN_HASH_10_BITS ? 12 : (type == FTX_CALLSIGN_HASH_12_BITS ? 10 : 0);
  int at = (int)((((hash >> (12 - shift)) & 0x3FFu) * 23) % FTX_HASHES);
  for (int tries = 0; tries < FTX_HASHES && t->entries[at].call[0] != '\0'; tries++, at = (at + 1) % FTX_HASHES) {
    if (((t->entries[at].hash & 0x3FFFFFu) >> shift) == hash) {
      strcpy(call, t->entries[at].call);
      return true;
    }
  }
  return false;
}

// A call unheard for FTX_HASH_SLOTS slots is forgotten; the rest age a slot.
// The table is filled again, so no entry sits behind a freed one its probe
// would stop at.
static void ftx_hash_age(FtxHashes* t) {
  FtxHashes was = *t;
  memset(t, 0, sizeof *t);
  for (int i = 0; i < FTX_HASHES; i++) {
    const FtxHash* e = &was.entries[i];
    uint32_t age = e->hash >> 24;
    if (e->call[0] != '\0' && age < FTX_HASH_SLOTS) ftx_hash_put(t, e->call, ((age + 1) << 24) | (e->hash & 0x3FFFFFu));
  }
}

static ftx_callsign_hash_interface_t g_ftx_hash_if = {ftx_hash_lookup, ftx_hash_save};

// --- The signal a message is ----------------------------------------------------------

typedef struct {
  ftx_protocol_t protocol;
  const char* mode;
  double slot_s;
  double symbol_s;
  double bt;  // the Gaussian filter's bandwidth-time product
  int nn;     // channel symbols
} FtxProtocol;

static const FtxProtocol g_ftx_ft8 = {FTX_PROTOCOL_FT8, "FT8", FT8_SLOT_TIME, FT8_SYMBOL_PERIOD, 2.0, FT8_NN};
static const FtxProtocol g_ftx_ft4 = {FTX_PROTOCOL_FT4, "FT4", FT4_SLOT_TIME, FT4_SYMBOL_PERIOD, 1.0, FT4_NN};

static const FtxProtocol* ftx_protocol(const char* kind) {
  if (kind != NULL && strcmp(kind, "ft8") == 0) return &g_ftx_ft8;
  if (kind != NULL && strcmp(kind, "ft4") == 0) return &g_ftx_ft4;
  return NULL;
}

static void ftx_tones(const FtxProtocol* p, const uint8_t* payload, uint8_t* tones) {
  if (p->protocol == FTX_PROTOCOL_FT8) ft8_encode(payload, tones);
  else ft4_encode(payload, tones);
}

// The phase of [tones] keyed as GFSK at 0 Hz, [nsps] samples a symbol, into
// [phase] (nn · nsps long); [dphi] holds (nn + 2) · nsps, [pulse] 3 · nsps.
static void ftx_gfsk_phase(const FtxProtocol* p, const uint8_t* tones, int nsps, double* dphi, double* pulse, double* phase) {
  double c = MODEM_PI * sqrt(2 / log(2.0));
  for (int i = 0; i < 3 * nsps; i++) {
    double t = (double)i / nsps - 1.5;
    pulse[i] = (erf(c * p->bt * (t + 0.5)) - erf(c * p->bt * (t - 0.5))) / 2;
  }
  int n = p->nn * nsps;
  double peak = 2 * MODEM_PI / nsps;  // a tone's spacing is its symbol rate
  memset(dphi, 0, sizeof(double) * (size_t)(n + 2 * nsps));
  for (int s = 0; s < p->nn; s++) {
    for (int j = 0; j < 3 * nsps; j++) dphi[s * nsps + j] += peak * tones[s] * pulse[j];
  }
  // The first and last symbols held on past either end, as the transmitter
  // ramps them.
  for (int j = 0; j < 2 * nsps; j++) {
    dphi[j] += peak * pulse[j + nsps] * tones[0];
    dphi[j + p->nn * nsps] += peak * pulse[j] * tones[p->nn - 1];
  }
  double phi = 0;
  for (int k = 0; k < n; k++) {
    phase[k] = phi;
    phi = fmod(phi + dphi[k + nsps], 2 * MODEM_PI);
  }
}

// --- The kind -------------------------------------------------------------------------

typedef struct {
  ftx_message_t message;
  char text[FTX_MAX_MESSAGE_LENGTH];
  double hz;
  double time_s;  // from the slot's start
  double power;   // its fitted power, in the audio's units
} FtxDecode;

typedef struct {
  const FtxProtocol* p;
  int nsps;      // samples a symbol at FTX_RATE
  int slot_total;  // a slot's samples
  int slot_len;  // what the waterfall takes of it
  int length;    // a message's samples
  monitor_t mon;
  float* audio;  // the slot being heard
  float* work;   // it, with what was decoded taken out
  double* dphi;
  double* pulse;
  double* phase;
  float* base_re;  // the decode being taken out, as a unit phasor at 0 Hz
  float* base_im;
  float* ref_re;  // and at its frequency
  float* ref_im;
  float* mix_re;  // the audio mixed down by the phasor at 0 Hz
  float* mix_im;
  double* turn_re;  // a tone's turn within a symbol, sample by sample
  double* turn_im;
  double* sum_re;  // and prefix sums of its fit
  double* sum_im;
  int* sum_n;
  double* fit_re;
  double* fit_im;
  int64_t slot;     // INT64_MIN: none yet
  int64_t next_frame;
  int pos;
  int heard;
  int decoded;
  FtxDecode decodes[FTX_DECODES_MAX];
  FtxHashes hashes;
} Ftx;

static void ftx_destroy(void* self) {
  Ftx* f = (Ftx*)self;
  if (f == NULL) return;
  monitor_free(&f->mon);
  free(f->audio);
  free(f->work);
  free(f->dphi);
  free(f->pulse);
  free(f->phase);
  free(f->base_re);
  free(f->base_im);
  free(f->ref_re);
  free(f->ref_im);
  free(f->mix_re);
  free(f->mix_im);
  free(f->turn_re);
  free(f->turn_im);
  free(f->sum_re);
  free(f->sum_im);
  free(f->sum_n);
  free(f->fit_re);
  free(f->fit_im);
  free(f);
}

static void* ftx_create_for(const FtxProtocol* p) {
  Ftx* f = (Ftx*)calloc(1, sizeof(Ftx));
  if (f == NULL) return NULL;
  f->p = p;
  monitor_config_t cfg = {FTX_MIN_HZ, FTX_MAX_HZ, FTX_RATE, 2, 2, p->protocol};
  monitor_init(&f->mon, &cfg);
  f->nsps = f->mon.block_size;
  f->slot_total = (int)lround(p->slot_s * FTX_RATE);
  f->slot_len = f->mon.wf.max_blocks * f->mon.block_size;
  f->length = p->nn * f->nsps;
  f->slot = INT64_MIN;
  size_t n = (size_t)f->length;
  f->audio = (float*)calloc((size_t)f->slot_len, sizeof(float));
  f->work = (float*)calloc((size_t)f->slot_len, sizeof(float));
  f->dphi = (double*)calloc(n + 2 * (size_t)f->nsps, sizeof(double));
  f->pulse = (double*)calloc(3 * (size_t)f->nsps, sizeof(double));
  f->phase = (double*)calloc(n, sizeof(double));
  f->base_re = (float*)calloc(n, sizeof(float));
  f->base_im = (float*)calloc(n, sizeof(float));
  f->ref_re = (float*)calloc(n, sizeof(float));
  f->ref_im = (float*)calloc(n, sizeof(float));
  f->mix_re = (float*)calloc(n, sizeof(float));
  f->mix_im = (float*)calloc(n, sizeof(float));
  f->turn_re = (double*)calloc((size_t)f->nsps, sizeof(double));
  f->turn_im = (double*)calloc((size_t)f->nsps, sizeof(double));
  f->sum_re = (double*)calloc(n + 1, sizeof(double));
  f->sum_im = (double*)calloc(n + 1, sizeof(double));
  f->sum_n = (int*)calloc(n + 1, sizeof(int));
  f->fit_re = (double*)calloc(n, sizeof(double));
  f->fit_im = (double*)calloc(n, sizeof(double));
  const monitor_t* mon = &f->mon;
  if (mon->window == NULL || mon->last_frame == NULL || mon->timedata == NULL || mon->freqdata == NULL || mon->fft_cfg == NULL ||
      mon->wf.mag == NULL || f->audio == NULL || f->work == NULL || f->dphi == NULL || f->pulse == NULL ||
      f->phase == NULL || f->base_re == NULL || f->base_im == NULL || f->ref_re == NULL || f->ref_im == NULL || f->mix_re == NULL ||
      f->mix_im == NULL || f->turn_re == NULL || f->turn_im == NULL || f->sum_re == NULL || f->sum_im == NULL || f->sum_n == NULL ||
      f->fit_re == NULL || f->fit_im == NULL) {
    ftx_destroy(f);
    return NULL;
  }
  return f;
}

static void* ftx8_create(void) { return ftx_create_for(&g_ftx_ft8); }
static void* ftx4_create(void) { return ftx_create_for(&g_ftx_ft4); }

static int ftx_set(void* self, const char* key, double value) {
  (void)self;
  (void)key;
  (void)value;
  return -1;
}

static void ftx_track(void* self, int64_t stream, double hz, double width, ModemEmit* emit) {
  (void)self;
  (void)stream;
  (void)hz;
  (void)width;
  (void)emit;
}

static void ftx_untrack(void* self, int64_t stream, ModemEmit* emit) {
  (void)self;
  (void)stream;
  (void)emit;
}

// The slot's waterfall, from the audio as it stands.
static void ftx_waterfall(Ftx* f) {
  memset(f->mon.last_frame, 0, sizeof(float) * (size_t)f->mon.nfft);
  monitor_reset(&f->mon);
  for (int b = 0; b < f->mon.wf.max_blocks; b++) monitor_process(&f->mon, f->work + (size_t)b * f->mon.block_size);
}

// [turn_re]/[turn_im]: a tone at [hz] over one symbol, sample by sample.
// The trigonometry a decode's fit needs stays to a symbol's worth: a phasor
// a whole message long, worked out sample by sample for every frequency the
// fit tries, holds the modem's thread past what its tap keeps on a busy
// band.
static void ftx_turn(Ftx* f, double hz) {
  double w = 2 * MODEM_PI * hz / FTX_RATE;
  for (int j = 0; j < f->nsps; j++) f->turn_re[j] = cos(w * j), f->turn_im[j] = sin(w * j);
}

// The decode's phasor at [hz], from its phasor at 0 Hz.
static void ftx_reference(Ftx* f, double hz) {
  ftx_turn(f, hz);
  double w = 2 * MODEM_PI * hz / FTX_RATE;
  for (int s = 0; s < f->p->nn; s++) {
    double lap_re = cos(w * s * f->nsps), lap_im = sin(w * s * f->nsps);
    for (int j = 0; j < f->nsps; j++) {
      int k = s * f->nsps + j;
      double r_re = lap_re * f->turn_re[j] - lap_im * f->turn_im[j];
      double r_im = lap_re * f->turn_im[j] + lap_im * f->turn_re[j];
      f->ref_re[k] = (float)(f->base_re[k] * r_re - f->base_im[k] * r_im);
      f->ref_im[k] = (float)(f->base_re[k] * r_im + f->base_im[k] * r_re);
    }
  }
}

// How well the reference, started at [start] in the slot, matches the audio:
// each symbol's mix summed coherently, their powers summed.
static double ftx_coherence(const Ftx* f, int start) {
  double total = 0;
  for (int s = 0; s < f->p->nn; s++) {
    double re = 0, im = 0;
    for (int j = 0; j < f->nsps; j++) {
      int k = s * f->nsps + j, at = start + k;
      if (at < 0 || at >= f->slot_len) continue;
      re += f->work[at] * f->ref_re[k];
      im -= f->work[at] * f->ref_im[k];
    }
    total += re * re + im * im;
  }
  return total;
}

// The audio from [start] mixed down by the decode's phasor at 0 Hz.
static void ftx_mix(Ftx* f, int start) {
  for (int k = 0; k < f->length; k++) {
    int at = start + k;
    float x = at >= 0 && at < f->slot_len ? f->work[at] : 0;
    f->mix_re[k] = x * f->base_re[k];
    f->mix_im[k] = -x * f->base_im[k];
  }
}

// ftx_coherence at [hz], from the mix: within a symbol the tone turns as
// [turn] does, and where each symbol's turn starts changes no symbol's power.
static double ftx_coherence_at(Ftx* f, double hz) {
  ftx_turn(f, hz);
  double total = 0;
  for (int s = 0; s < f->p->nn; s++) {
    double re = 0, im = 0;
    for (int j = 0; j < f->nsps; j++) {
      int k = s * f->nsps + j;
      re += f->mix_re[k] * f->turn_re[j] + f->mix_im[k] * f->turn_im[j];
      im += f->mix_im[k] * f->turn_re[j] - f->mix_re[k] * f->turn_im[j];
    }
    total += re * re + im * im;
  }
  return total;
}

// Fits the reference's amplitude and phase to the audio from [start], slowly
// enough to follow fading but not keying, takes the fit out of the audio,
// and returns its power.
static double ftx_subtract(Ftx* f, int start) {
  int n = f->length, half = f->nsps / 2;
  f->sum_re[0] = f->sum_im[0] = 0;
  f->sum_n[0] = 0;
  for (int k = 0; k < n; k++) {
    int at = start + k, inside = at >= 0 && at < f->slot_len;
    double x = inside ? f->work[at] : 0;
    f->sum_re[k + 1] = f->sum_re[k] + x * f->ref_re[k];
    f->sum_im[k + 1] = f->sum_im[k] - x * f->ref_im[k];
    f->sum_n[k + 1] = f->sum_n[k] + inside;
  }
  // Two passes of a symbol-long average: a triangle two symbols wide.
  for (int pass = 0; pass < 2; pass++) {
    for (int k = 0; k < n; k++) {
      int lo = k - half < 0 ? 0 : k - half, hi = k + half + 1 > n ? n : k + half + 1;
      int count = f->sum_n[hi] - f->sum_n[lo];
      f->fit_re[k] = count > 0 ? (f->sum_re[hi] - f->sum_re[lo]) / count : 0;
      f->fit_im[k] = count > 0 ? (f->sum_im[hi] - f->sum_im[lo]) / count : 0;
    }
    if (pass == 1) break;
    for (int k = 0; k < n; k++) {
      int inside = f->sum_n[k + 1] > f->sum_n[k];
      f->sum_re[k + 1] = f->sum_re[k] + (inside ? f->fit_re[k] : 0);
      f->sum_im[k + 1] = f->sum_im[k] + (inside ? f->fit_im[k] : 0);
    }
  }
  double power = 0;
  int counted = 0;
  for (int k = 0; k < n; k++) {
    int at = start + k;
    if (at < 0 || at >= f->slot_len) continue;
    // The audio is A·cos(φ + θ); its mix with e^(−jφ), smoothed, is A/2·e^(jθ).
    f->work[at] -= (float)(2 * (f->fit_re[k] * f->ref_re[k] - f->fit_im[k] * f->ref_im[k]));
    power += 2 * (f->fit_re[k] * f->fit_re[k] + f->fit_im[k] * f->fit_im[k]);
    counted++;
  }
  return counted > 0 ? power / counted : 0;
}

// Places [d] closer than the waterfall does, a quarter symbol either way and
// half a tone, then takes it out of the audio.
static void ftx_take_out(Ftx* f, FtxDecode* d) {
  uint8_t tones[FT4_NN > FT8_NN ? FT4_NN : FT8_NN];
  ftx_tones(f->p, d->message.payload, tones);
  ftx_gfsk_phase(f->p, tones, f->nsps, f->dphi, f->pulse, f->phase);
  for (int k = 0; k < f->length; k++) f->base_re[k] = (float)cos(f->phase[k]), f->base_im[k] = (float)sin(f->phase[k]);
  int start = (int)lround(d->time_s * FTX_RATE);
  double spacing = 1 / f->p->symbol_s;
  ftx_reference(f, d->hz);
  int best_start = start;
  double best = -1;
  for (int step = -4; step <= 4; step++) {
    int at = start + step * f->nsps / 16;
    double c = ftx_coherence(f, at);
    if (c > best) best = c, best_start = at;
  }
  double best_hz = d->hz;
  best = -1;
  ftx_mix(f, best_start);
  for (int step = -8; step <= 8; step++) {
    double hz = d->hz + step * spacing / 32;
    double c = ftx_coherence_at(f, hz);
    if (c > best) best = c, best_hz = hz;
  }
  ftx_reference(f, best_hz);
  d->hz = best_hz;
  d->time_s = (double)best_start / FTX_RATE;
  d->power = ftx_subtract(f, best_start);
}

// The noise's power in FTX_SNR_HZ, from the waterfall's median cell. A cell
// is |Σ w·x|² with w the analysis window, (2/nfft)·Hann; white noise of
// variance σ² gives it a mean of σ²·1.5/nfft, and a median ln 2 of that.
static double ftx_noise(const Ftx* f) {
  const ftx_waterfall_t* wf = &f->mon.wf;
  int64_t cells = (int64_t)wf->num_blocks * wf->block_stride;
  if (cells <= 0) return 0;
  int64_t counts[256] = {0};
  for (int64_t i = 0; i < cells; i++) counts[wf->mag[i]]++;
  int64_t seen = 0;
  int median = 0;
  for (; median < 256; median++) {
    seen += counts[median];
    if (seen * 2 >= cells) break;
  }
  double cell = pow(10, (median * 0.5 - 120) / 10);
  double variance = cell / log(2.0) * f->mon.nfft / 1.5;
  return variance * FTX_SNR_HZ / (FTX_RATE / 2.0);
}

static void ftx_decode(Ftx* f, ModemEmit* emit) {
  f->decoded = 1;
  memcpy(f->work, f->audio, sizeof(float) * (size_t)f->slot_len);
  FtxHashes* was = g_ftx_hashes;
  g_ftx_hashes = &f->hashes;
  int count = 0;
  ftx_candidate_t candidates[FTX_CANDIDATES];
  for (int pass = 0; pass < FTX_PASSES && count < FTX_DECODES_MAX; pass++) {
    ftx_waterfall(f);
    int found = ftx_find_candidates(&f->mon.wf, FTX_CANDIDATES, candidates, FTX_MIN_SCORE);
    int added = 0;
    for (int c = 0; c < found && count < FTX_DECODES_MAX; c++) {
      const ftx_candidate_t* cand = &candidates[c];
      ftx_message_t message;
      ftx_decode_status_t status;
      if (!ftx_decode_candidate(&f->mon.wf, cand, FTX_LDPC_ITERATIONS, &message, &status)) continue;
      int seen = 0;
      for (int i = 0; i < count && !seen; i++) seen = memcmp(f->decodes[i].message.payload, message.payload, sizeof message.payload) == 0;
      if (seen) continue;
      FtxDecode* d = &f->decodes[count];
      ftx_message_offsets_t offsets;
      if (ftx_message_decode(&message, &g_ftx_hash_if, d->text, &offsets) != FTX_MESSAGE_RC_OK) continue;
      d->message = message;
      d->hz = (f->mon.min_bin + cand->freq_offset + (double)cand->freq_sub / f->mon.wf.freq_osr) / f->mon.symbol_period;
      // A waterfall block is analysed over two symbols, ending half a symbol
      // past it: the block holding a symbol whole is the one after it starts.
      d->time_s = (cand->time_offset + (double)cand->time_sub / f->mon.wf.time_osr - 1) * f->mon.symbol_period;
      ftx_take_out(f, d);
      count++;
      added++;
    }
    if (added == 0) break;
  }
  ftx_waterfall(f);
  double noise = ftx_noise(f);
  int64_t slot_ms = llround((double)f->slot * f->p->slot_s * 1000);
  for (int i = 0; i < count; i++) {
    FtxDecode* d = &f->decodes[i];
    double snr = noise > 0 && d->power > 0 ? 10 * log10(d->power / noise) : NAN;
    modem_emit_decode(emit, f->p->mode, slot_ms, d->time_s - FTX_START_S, d->hz, snr, d->text);
  }
  modem_emit_slot(emit, f->p->mode, slot_ms, count);
  ftx_hash_age(&f->hashes);
  g_ftx_hashes = was;
}

// A new slot: the last one read first, if enough of it was heard and its
// end never came.
static void ftx_begin(Ftx* f, int64_t slot, ModemEmit* emit) {
  if (f->slot != INT64_MIN && !f->decoded && f->heard >= FTX_HEARD_ENOUGH * f->slot_len) ftx_decode(f, emit);
  memset(f->audio, 0, sizeof(float) * (size_t)f->slot_len);
  f->slot = slot;
  f->heard = 0;
  f->decoded = 0;
}

static void ftx_process(void* self, const float* x, int n, int64_t first, ModemEmit* emit) {
  Ftx* f = (Ftx*)self;
  double utc = modem_utc_s(emit, first);
  if (isnan(utc)) {
    f->next_frame = first + n;
    return;
  }
  int64_t slot = (int64_t)floor(utc / f->p->slot_s);
  int pos = (int)llround((utc - (double)slot * f->p->slot_s) * FTX_RATE);
  if (pos >= f->slot_total) slot++, pos -= f->slot_total;
  int64_t drift = f->slot == INT64_MIN ? INT64_MAX : (slot - f->slot) * f->slot_total + pos - f->pos;
  if (first != f->next_frame || drift > FTX_RESYNC_SAMPLES || drift < -FTX_RESYNC_SAMPLES) {
    if (slot != f->slot) ftx_begin(f, slot, emit);
    f->pos = pos;
  }
  for (int i = 0; i < n; i++) {
    if (f->pos >= f->slot_total) {
      ftx_begin(f, f->slot + 1, emit);
      f->pos = 0;
    }
    if (f->pos < f->slot_len) {
      f->audio[f->pos] = x[i];
      f->heard++;
      if (f->pos == f->slot_len - 1 && !f->decoded && f->heard >= FTX_HEARD_ENOUGH * f->slot_len) ftx_decode(f, emit);
    }
    f->pos++;
  }
  f->next_frame = first + n;
}

// What was lost stays silent in the slot; the clock places what comes next.
static void ftx_gap(void* self, int64_t first, ModemEmit* emit) {
  (void)self;
  (void)first;
  (void)emit;
}

static const ModemKind g_modem_ft8 = {
    "ft8", FTX_RATE, ftx8_create, ftx_destroy, ftx_set, ftx_track, ftx_untrack, ftx_process, ftx_gap,
};

static const ModemKind g_modem_ft4 = {
    "ft4", FTX_RATE, ftx4_create, ftx_destroy, ftx_set, ftx_track, ftx_untrack, ftx_process, ftx_gap,
};

// --- Making a message's audio ---------------------------------------------------------

int halo_modem_ftx_synth(const char* kind, const char* text, double audio_hz, int rate, float* out, int max, char* err, int err_len) {
  const FtxProtocol* p = ftx_protocol(kind);
  if (p == NULL || text == NULL || rate <= 0) {
    if (err != NULL && err_len > 0) snprintf(err, (size_t)err_len, "%s", "no such mode");
    return -1;
  }
  int nsps = (int)lround(rate * p->symbol_s);
  int n = p->nn * nsps;
  if (out == NULL) return n;
  if (max < n) {
    if (err != NULL && err_len > 0) snprintf(err, (size_t)err_len, "%s", "too little room");
    return -1;
  }
  FtxHashes* hashes = (FtxHashes*)calloc(1, sizeof(FtxHashes));
  double* dphi = (double*)calloc((size_t)n + 2 * (size_t)nsps, sizeof(double));
  double* pulse = (double*)calloc(3 * (size_t)nsps, sizeof(double));
  double* phase = (double*)calloc((size_t)n, sizeof(double));
  int result = -1;
  if (hashes != NULL && dphi != NULL && pulse != NULL && phase != NULL) {
    FtxHashes* was = g_ftx_hashes;
    g_ftx_hashes = hashes;
    ftx_message_t message;
    ftx_message_init(&message);
    ftx_message_rc_t rc = ftx_message_encode(&message, &g_ftx_hash_if, text);
    g_ftx_hashes = was;
    if (rc == FTX_MESSAGE_RC_OK) {
      uint8_t tones[FT4_NN > FT8_NN ? FT4_NN : FT8_NN];
      ftx_tones(p, message.payload, tones);
      ftx_gfsk_phase(p, tones, nsps, dphi, pulse, phase);
      int ramp = nsps / 8;
      for (int k = 0; k < n; k++) {
        double envelope = 1;
        if (k < ramp) envelope = (1 - cos(MODEM_PI * k / ramp)) / 2;
        else if (k >= n - ramp) envelope = (1 - cos(MODEM_PI * (n - 1 - k) / ramp)) / 2;
        out[k] = (float)(envelope * sin(phase[k] + 2 * MODEM_PI * audio_hz * k / rate));
      }
      result = n;
    } else if (err != NULL && err_len > 0) {
      snprintf(err, (size_t)err_len, "cannot encode \"%s\"", text);
    }
  } else if (err != NULL && err_len > 0) {
    snprintf(err, (size_t)err_len, "%s", "out of memory");
  }
  free(hashes);
  free(dphi);
  free(pulse);
  free(phase);
  return result;
}
