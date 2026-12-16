// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The skimmers (docs/design/modems.md § 10): CW or RTTY read across a band
// of an SDR's IQ. Part of halo_modem.c's translation unit, after the CW and
// RTTY kinds, whose decoders they run once for each station they find.
//
// The front end mixes the range's middle to zero and halves the rate while
// the range still fits, so a wide stream costs its search and its channels
// no more than the range needs. The search transforms that, Welch-averaged
// over half a second, and finds the tones that stand clear of the range's
// median, as the CW kind's own search does across an audio passband: a CW
// station is one, an RTTY station two, 170 Hz apart. Each station gets a
// channel: mixed to zero, brought down to 8 kHz, narrowed to a kilohertz,
// and raised by 1 kHz for a decoder of its own that hears nothing but that
// one station: CW at a 1 kHz pitch, RTTY with its tones either side of it.
// A channel follows its station as it drifts, and closes when the search
// has not seen it for fifteen seconds.
//
// Frequencies said are the radio's, in Hz, an RTTY station's its mark, the
// higher tone: the channel's emit adds the station's frequency, less where
// its decoder hears it, to the decoder's.

#define SKIM_PITCH_HZ 1000.0
#define SKIM_RTTY_MARK_HZ (SKIM_PITCH_HZ + RTTY_SHIFT_HZ / 2)  // the pair's middle at the pitch, its mark the higher
#define SKIM_RTTY_PAIRING_HZ 20.0    // off the shift, still one station
#define SKIM_RTTY_PAIR_DB 10.0       // the weaker tone at most this far under the stronger
#define SKIM_CUTOFF_HZ 500.0         // a channel's own width either side of its carrier
#define SKIM_CHANNEL_PASS_HZ 2000.0  // the decimating filter's: whatever it lets by, the channel's own takes out
#define SKIM_MAX_CHANNELS 64
#define SKIM_DEFAULT_CHANNELS 32
#define SKIM_FRONT_MIN_RATE 16000    // the front end's least: two of a channel's 8 kHz
#define SKIM_EDGE 0.45               // of the IQ's rate either side of its centre: past it is the radio's own filter's roll-off
#define SKIM_MAX_WIDTH_HZ 250000.0   // the widest range read; a wider one is read around its middle
#define SKIM_BIN_HZ 25.0             // the search's resolution, at most
#define SKIM_SEARCH_EVERY_S 0.25
#define SKIM_RISE_DB 12.0
#define SKIM_SEPARATION_HZ 60.0
#define SKIM_SHADOW_HZ 150.0
#define SKIM_SHADOW_DB 25.0
#define SKIM_DROP_S 15.0
#define SKIM_MAX_PEAKS 256
#define SKIM_HALFBAND_TAPS 23
#define SKIM_MAX_HALVINGS 12
#define SKIM_OUT_BLOCK 256

typedef struct {
  float history[2 * SKIM_HALFBAND_TAPS];  // complex, a ring
  int at;
  int odd;
} SkimHalving;

typedef struct {
  int used;
  int64_t id;
  double hz;                        // the carrier, the radio's
  double rot_re, rot_im;            // the mixer that puts it at zero, at the front end's rate
  double step_re, step_im;
  float* history;                   // the decimator's, complex, each sample twice: [taps] apart, so the window is one run
  int history_at;
  int phase;
  double t;                         // the next 8 kHz output's place between the last two decimated samples
  double prev_re, prev_im;
  double zi[CW_FILTER_STAGES][2], zq[CW_FILTER_STAGES][2];
  int up;                           // the pitch's eighth: 1 kHz at 8 kHz turns an eighth a sample
  float out[SKIM_OUT_BLOCK];
  int out_n;
  int64_t cw_frames;
  double last_seen_s;
  Cw* cw;      // a CW skimmer's decoder
  Rtty* rtty;  // an RTTY skimmer's
  ModemEmit emit;
} SkimChannel;

typedef struct {
  int rtty;  // reads RTTY, else CW

  // What the caller set.
  double from_hz, to_hz;
  int max_channels;
  double rise_db;
  double wpm;
  int dirty;

  // What the IQ is.
  int rate;
  double center_hz;
  int64_t input_frame;

  // The range read, as it fits the IQ; none when it does not.
  int reading;
  double lo_hz, hi_hz, mid_hz;
  int front_rate;
  int halvings;
  double front_re, front_im, front_step_re, front_step_im;
  SkimHalving halving[SKIM_MAX_HALVINGS];
  float halfband[SKIM_HALFBAND_TAPS];
  int64_t front_frames;

  // The channels' decimation to [channel_rate], at least 8 kHz.
  int channel_decimation;
  int channel_taps;
  double channel_rate;
  float* channel_coefficients;
  ModemLowpass channel_filter;
  SkimChannel channels[SKIM_MAX_CHANNELS];

  // The search.
  int fft_size;
  kiss_fft_cfg fft;
  kiss_fft_cpx* fft_in;
  kiss_fft_cpx* fft_out;
  float* hann;
  int fft_filled;
  double* power;     // summed since the last search, bin by bin
  int power_count;
  double* smoothed;
  double* sorted;
  int since_search;
  int search_every;
} Skim;

static const double g_skim_up_cos[8] = {1, 0.70710678118654752, 0, -0.70710678118654752, -1, -0.70710678118654752, 0, 0.70710678118654752};
static const double g_skim_up_sin[8] = {0, 0.70710678118654752, 1, 0.70710678118654752, 0, -0.70710678118654752, -1, -0.70710678118654752};

static void* skim_create(int rtty) {
  Skim* s = (Skim*)calloc(1, sizeof(Skim));
  if (s == NULL) return NULL;
  s->rtty = rtty;
  s->max_channels = SKIM_DEFAULT_CHANNELS;
  s->rise_db = SKIM_RISE_DB;
  s->wpm = 20;
  // The half-band low-pass every halving shares: a Blackman-windowed sinc at a quarter of the rate.
  int mid = SKIM_HALFBAND_TAPS / 2;
  double sum = 0;
  for (int i = 0; i < SKIM_HALFBAND_TAPS; i++) {
    int k = i - mid;
    double sinc = k == 0 ? 0.5 : (k % 2 == 0 ? 0 : sin(MODEM_PI * k / 2) / (MODEM_PI * k));
    double w = 0.42 - 0.5 * cos(2 * MODEM_PI * i / (SKIM_HALFBAND_TAPS - 1)) + 0.08 * cos(4 * MODEM_PI * i / (SKIM_HALFBAND_TAPS - 1));
    s->halfband[i] = (float)(sinc * w);
    sum += sinc * w;
  }
  for (int i = 0; i < SKIM_HALFBAND_TAPS; i++) s->halfband[i] = (float)(s->halfband[i] / sum);
  return s;
}

static void* skim_create_cw(void) { return skim_create(0); }
static void* skim_create_rtty(void) { return skim_create(1); }

static void skim_free_search(Skim* s) {
  free(s->fft);
  free(s->fft_in);
  free(s->fft_out);
  free(s->hann);
  free(s->power);
  free(s->smoothed);
  free(s->sorted);
  free(s->channel_coefficients);
  s->fft = NULL;
  s->fft_in = s->fft_out = NULL;
  s->hann = NULL;
  s->power = s->smoothed = s->sorted = NULL;
  s->channel_coefficients = NULL;
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    free(s->channels[i].history);
    s->channels[i].history = NULL;
  }
}

static void skim_destroy(void* self) {
  Skim* s = (Skim*)self;
  skim_free_search(s);
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    free(s->channels[i].cw);
    free(s->channels[i].rtty);
  }
  free(s);
}

static int skim_set(void* self, const char* key, double value) {
  Skim* s = (Skim*)self;
  if (strcmp(key, "from") == 0 || strcmp(key, "to") == 0) {
    if (s != NULL) {
      if (key[0] == 'f') s->from_hz = value;
      else s->to_hz = value;
      s->dirty = 1;
    }
    return 0;
  }
  if (strcmp(key, "streams") == 0) {
    if (s != NULL) s->max_channels = (int)cw_clamp(value, 0, SKIM_MAX_CHANNELS);
    return 0;
  }
  if (strcmp(key, "threshold") == 0) {
    if (s != NULL) s->rise_db = cw_clamp(value, 3, 40);
    return 0;
  }
  return -1;
}

static int skim_set_cw(void* self, const char* key, double value) {
  if (strcmp(key, "wpm") == 0) {
    if (self != NULL) ((Skim*)self)->wpm = cw_clamp(value, 5, 60);
    return 0;
  }
  return skim_set(self, key, value);
}

static void skim_report(Skim* s, SkimChannel* ch) {
  if (s->rtty) rtty_report(&ch->rtty->streams[0], &ch->emit);
  else cw_report(&ch->cw->streams[0], &ch->emit);
}

static void skim_close_channel(Skim* s, SkimChannel* ch) {
  if (s->rtty) rtty_close(&ch->rtty->streams[0], &ch->emit);
  else cw_close(&ch->cw->streams[0], &ch->emit);
  ch->used = 0;
}

// A rotating phasor's step for [hz] at [rate].
static void skim_step(double hz, int rate, double* re, double* im) {
  *re = cos(2 * MODEM_PI * hz / rate);
  *im = sin(2 * MODEM_PI * hz / rate);
}

static void skim_tune_channel(Skim* s, SkimChannel* ch, double hz) {
  ch->hz = hz;
  // Its middle down by its offset from the range's, which the front end put
  // at zero: an RTTY station's is half its shift under its mark.
  double middle = s->rtty ? hz - RTTY_SHIFT_HZ / 2 : hz;
  skim_step(-(middle - s->mid_hz), s->front_rate, &ch->step_re, &ch->step_im);
  ch->emit.hz_offset = hz - (s->rtty ? SKIM_RTTY_MARK_HZ : SKIM_PITCH_HZ);
}

// Everything heard so far is gone: each channel says it is lost, and the
// front end, the channels' filters and the search are made again for the
// range as it now fits the IQ.
static void skim_reset(Skim* s, ModemEmit* emit) {
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    if (s->channels[i].used) skim_close_channel(s, &s->channels[i]);
  }
  skim_free_search(s);
  s->dirty = 0;
  s->reading = 0;
  if (s->rate <= 0) return;
  double edge = SKIM_EDGE * s->rate;
  double from = s->from_hz > 0 ? s->from_hz : s->center_hz - edge;
  double to = s->to_hz > 0 ? s->to_hz : s->center_hz + edge;
  if (to - from > SKIM_MAX_WIDTH_HZ) {
    double mid = (from + to) / 2;
    from = mid - SKIM_MAX_WIDTH_HZ / 2;
    to = mid + SKIM_MAX_WIDTH_HZ / 2;
  }
  if (from < s->center_hz - edge) from = s->center_hz - edge;
  if (to > s->center_hz + edge) to = s->center_hz + edge;
  if (to - from < 2 * SKIM_SEPARATION_HZ + (s->rtty ? RTTY_SHIFT_HZ : 0)) {
    modem_emit_range(emit, NAN, NAN);
    return;
  }
  s->lo_hz = from;
  s->hi_hz = to;
  s->mid_hz = (from + to) / 2;

  // Halved while the next rate is still twice the range, and two of a
  // channel's rates. Any closer, and what lies just past the range folds
  // back into it through the half-band's skirt, a station heard twice.
  int rate = s->rate, halvings = 0;
  while (halvings < SKIM_MAX_HALVINGS && rate % 2 == 0 && rate / 2 >= 2 * (to - from) && rate / 2 >= SKIM_FRONT_MIN_RATE) {
    rate /= 2;
    halvings++;
  }
  s->front_rate = rate;
  s->halvings = halvings;
  memset(s->halving, 0, sizeof s->halving);
  s->front_re = 1;
  s->front_im = 0;
  skim_step(-(s->mid_hz - s->center_hz), s->rate, &s->front_step_re, &s->front_step_im);
  s->front_frames = 0;

  int d = rate / CW_RATE;
  if (d < 1) d = 1;
  s->channel_decimation = d;
  s->channel_rate = (double)rate / d;
  s->channel_taps = 16 * d + 1;
  s->channel_coefficients = (float*)calloc((size_t)s->channel_taps, sizeof(float));
  int size = 1;
  while ((double)rate / size > SKIM_BIN_HZ) size *= 2;
  s->fft_size = size;
  s->fft = kiss_fft_alloc(size, 0, NULL, NULL);
  s->fft_in = (kiss_fft_cpx*)calloc((size_t)size, sizeof(kiss_fft_cpx));
  s->fft_out = (kiss_fft_cpx*)calloc((size_t)size, sizeof(kiss_fft_cpx));
  s->hann = (float*)calloc((size_t)size, sizeof(float));
  s->power = (double*)calloc((size_t)size, sizeof(double));
  s->smoothed = (double*)calloc((size_t)size, sizeof(double));
  s->sorted = (double*)calloc((size_t)size, sizeof(double));
  int histories = 1;
  for (int i = 0; i < SKIM_MAX_CHANNELS && histories; i++) {
    s->channels[i].history = (float*)calloc((size_t)s->channel_taps * 4, sizeof(float));
    histories = s->channels[i].history != NULL;
  }
  if (s->channel_coefficients == NULL || s->fft == NULL || s->fft_in == NULL || s->fft_out == NULL || s->hann == NULL || s->power == NULL ||
      s->smoothed == NULL || s->sorted == NULL || !histories) {
    skim_free_search(s);
    return;
  }
  for (int i = 0; i < size; i++) s->hann[i] = (float)(0.5 - 0.5 * cos(2 * MODEM_PI * i / (size - 1)));
  double cutoff = SKIM_CHANNEL_PASS_HZ / rate, sum = 0;
  int mid = s->channel_taps / 2;
  for (int i = 0; i < s->channel_taps; i++) {
    int k = i - mid;
    double sinc = k == 0 ? 2 * cutoff : sin(2 * MODEM_PI * cutoff * k) / (MODEM_PI * k);
    double w = 0.42 - 0.5 * cos(2 * MODEM_PI * i / (s->channel_taps - 1)) + 0.08 * cos(4 * MODEM_PI * i / (s->channel_taps - 1));
    s->channel_coefficients[i] = (float)(sinc * w);
    sum += sinc * w;
  }
  for (int i = 0; i < s->channel_taps; i++) s->channel_coefficients[i] = (float)(s->channel_coefficients[i] / sum);
  modem_lowpass(&s->channel_filter, CW_FILTER_STAGES, SKIM_CUTOFF_HZ, CW_RATE);
  s->fft_filled = 0;
  s->power_count = 0;
  s->since_search = 0;
  s->search_every = (int)(SKIM_SEARCH_EVERY_S * rate);
  s->reading = 1;
  modem_emit_range(emit, s->lo_hz, s->hi_hz);
}

static void skim_retune(void* self, int rate, double center_hz, int64_t first, ModemEmit* emit) {
  Skim* s = (Skim*)self;
  s->rate = rate;
  s->center_hz = center_hz;
  s->input_frame = first;
  skim_reset(s, emit);
}

static double skim_now_s(const Skim* s) { return (double)s->front_frames / s->front_rate; }

static SkimChannel* skim_open_channel(Skim* s, double hz, ModemEmit* emit) {
  int open = 0;
  SkimChannel* free_slot = NULL;
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    if (s->channels[i].used) open++;
    else if (free_slot == NULL) free_slot = &s->channels[i];
  }
  if (open >= s->max_channels || free_slot == NULL) return NULL;
  SkimChannel* ch = free_slot;
  // A decoder of its own, new: nothing of the station that last had the slot.
  Cw* cw = s->rtty ? NULL : (Cw*)cw_create();
  Rtty* rtty = s->rtty ? (Rtty*)rtty_create() : NULL;
  if (cw == NULL && rtty == NULL) return NULL;
  free(ch->cw);
  free(ch->rtty);
  float* history = ch->history;
  memset(ch, 0, sizeof *ch);
  ch->history = history;
  ch->cw = cw;
  ch->rtty = rtty;
  memset(history, 0, sizeof(float) * 4 * (size_t)s->channel_taps);
  if (cw != NULL) cw->initial_wpm = s->wpm;
  // The channel keeps the air's order: the mark, higher on the air, is the
  // higher tone, as an upper sideband hears it.
  if (rtty != NULL) rtty->reverse = 1;
  ch->used = 1;
  ch->rot_re = 1;
  ch->emit.modem = emit->modem;
  ch->emit.frame_base = s->input_frame;
  ch->emit.frame_scale = (double)s->rate / CW_RATE;
  skim_tune_channel(s, ch, hz);
  ch->last_seen_s = skim_now_s(s);
  ch->id = modem_new_stream_id(emit);
  if (rtty != NULL) rtty_open(rtty, &rtty->streams[0], ch->id, SKIM_RTTY_MARK_HZ, 0);
  else cw_open(cw, &cw->streams[0], ch->id, SKIM_PITCH_HZ, 0, 0);
  skim_report(s, ch);
  return ch;
}

static void skim_search(Skim* s, ModemEmit* emit) {
  int size = s->fft_size;
  if (s->power_count == 0) return;
  // Bins in order of frequency, from the most negative: bin j is (j - size/2) bins off the middle.
  double bin_hz = (double)s->front_rate / size;
  int lo = (int)ceil((s->lo_hz - s->mid_hz) / bin_hz) + size / 2;
  int hi = (int)floor((s->hi_hz - s->mid_hz) / bin_hz) + size / 2;
  if (lo < 1) lo = 1;
  if (hi > size - 2) hi = size - 2;
  if (hi - lo < 3) return;
  for (int j = 0; j < size; j++) {
    int k = (j + size / 2) % size;
    s->smoothed[j] = 0.5 * s->smoothed[j] + 0.5 * s->power[k] / s->power_count;
    s->power[k] = 0;
  }
  s->power_count = 0;
  int n = hi - lo + 1;
  memcpy(s->sorted, s->smoothed + lo, sizeof(double) * (size_t)n);
  qsort(s->sorted, (size_t)n, sizeof(double), cw_compare_double);
  double median = s->sorted[n / 2] + 1e-30;

  double peak_hz[SKIM_MAX_PEAKS], peak_db[SKIM_MAX_PEAKS];
  int peaks = 0;
  for (int j = lo; j <= hi; j++) {
    double v = s->smoothed[j];
    if (v <= s->smoothed[j - 1] || v < s->smoothed[j + 1]) continue;
    double db = 10 * log10(v / median);
    if (db < s->rise_db) continue;
    double l = 10 * log10(s->smoothed[j - 1] + 1e-30), c = 10 * log10(v), r = 10 * log10(s->smoothed[j + 1] + 1e-30);
    double denominator = l - 2 * c + r;
    double offset = denominator < 0 ? cw_clamp(0.5 * (l - r) / denominator, -0.5, 0.5) : 0;
    double hz = s->mid_hz + (j - size / 2 + offset) * bin_hz;
    // Strongest first; past the most kept, the weakest go.
    if (peaks == SKIM_MAX_PEAKS && peak_db[peaks - 1] >= db) continue;
    int at = peaks < SKIM_MAX_PEAKS ? peaks++ : SKIM_MAX_PEAKS - 1;
    while (at > 0 && peak_db[at - 1] < db) {
      peak_hz[at] = peak_hz[at - 1];
      peak_db[at] = peak_db[at - 1];
      at--;
    }
    peak_hz[at] = hz;
    peak_db[at] = db;
  }

  int clear[SKIM_MAX_PEAKS];
  for (int p = 0; p < peaks; p++) {
    clear[p] = 1;
    for (int q = 0; q < p && clear[p]; q++) {
      clear[p] = !(fabs(peak_hz[q] - peak_hz[p]) < SKIM_SHADOW_HZ && peak_db[q] - peak_db[p] > SKIM_SHADOW_DB);
    }
  }
  // The stations, strongest first: a CW station is a clear peak; an RTTY
  // station two, its shift apart and near each other's strength, said at
  // its mark, the higher. Two CW stations that happen to sit a shift apart
  // pair too, and their decoder never locks.
  double station_hz[SKIM_MAX_PEAKS];
  int stations = 0, paired[SKIM_MAX_PEAKS] = {0};
  for (int p = 0; p < peaks; p++) {
    if (!clear[p] || paired[p]) continue;
    if (!s->rtty) {
      station_hz[stations++] = peak_hz[p];
      continue;
    }
    for (int q = p + 1; q < peaks; q++) {
      if (!clear[q] || paired[q] || peak_db[p] - peak_db[q] > SKIM_RTTY_PAIR_DB) continue;
      if (fabs(fabs(peak_hz[q] - peak_hz[p]) - RTTY_SHIFT_HZ) > SKIM_RTTY_PAIRING_HZ) continue;
      paired[p] = paired[q] = 1;
      station_hz[stations++] = peak_hz[p] > peak_hz[q] ? peak_hz[p] : peak_hz[q];
      break;
    }
  }
  // Each channel claims the station nearest it, the nearest channel winning
  // one two reach, as the CW kind's search does.
  int claimed[SKIM_MAX_PEAKS];
  for (int t = 0; t < stations; t++) claimed[t] = -1;
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    SkimChannel* ch = &s->channels[i];
    if (!ch->used) continue;
    int nearest = -1;
    for (int t = 0; t < stations; t++) {
      double d = fabs(ch->hz - station_hz[t]);
      if (d < SKIM_SEPARATION_HZ && (nearest < 0 || d < fabs(ch->hz - station_hz[nearest]))) nearest = t;
    }
    if (nearest < 0) continue;
    int other = claimed[nearest];
    if (other < 0 || fabs(ch->hz - station_hz[nearest]) < fabs(s->channels[other].hz - station_hz[nearest])) claimed[nearest] = i;
  }
  double now = skim_now_s(s);
  for (int t = 0; t < stations; t++) {
    if (claimed[t] < 0) continue;
    SkimChannel* ch = &s->channels[claimed[t]];
    ch->last_seen_s = now;
    double was = ch->hz;
    skim_tune_channel(s, ch, ch->hz + 0.5 * (station_hz[t] - ch->hz));
    if (fabs(ch->hz - was) >= 1) skim_report(s, ch);
  }
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    SkimChannel* ch = &s->channels[i];
    if (ch->used && now - ch->last_seen_s > SKIM_DROP_S) skim_close_channel(s, ch);
  }
  for (int t = 0; t < stations; t++) {
    if (claimed[t] >= 0) continue;
    // Within a channel's reach, it is that channel's to hear, beside the
    // station it claimed: a second channel there reads the same signal.
    int near = 0;
    for (int i = 0; i < SKIM_MAX_CHANNELS && !near; i++) {
      near = s->channels[i].used && fabs(s->channels[i].hz - station_hz[t]) < SKIM_SEPARATION_HZ;
    }
    if (near) continue;
    if (skim_open_channel(s, station_hz[t], emit) == NULL) break;
  }
}

static void skim_flush(SkimChannel* ch) {
  if (ch->out_n == 0) return;
  if (ch->rtty != NULL) rtty_process(ch->rtty, ch->out, ch->out_n, ch->cw_frames, &ch->emit);
  else cw_process(ch->cw, ch->out, ch->out_n, ch->cw_frames, &ch->emit);
  ch->cw_frames += ch->out_n;
  ch->out_n = 0;
}

// One front-end sample through [ch]: mixed, decimated, brought to 8 kHz,
// narrowed, and raised to the pitch.
static void skim_channel_sample(Skim* s, SkimChannel* ch, double re, double im) {
  double mixed_re = re * ch->rot_re - im * ch->rot_im;
  double mixed_im = re * ch->rot_im + im * ch->rot_re;
  double rot_re = ch->rot_re * ch->step_re - ch->rot_im * ch->step_im;
  ch->rot_im = ch->rot_re * ch->step_im + ch->rot_im * ch->step_re;
  ch->rot_re = rot_re;
  int taps = s->channel_taps;
  float* history = ch->history;
  history[2 * ch->history_at] = history[2 * (ch->history_at + taps)] = (float)mixed_re;
  history[2 * ch->history_at + 1] = history[2 * (ch->history_at + taps) + 1] = (float)mixed_im;
  if (++ch->history_at == taps) ch->history_at = 0;
  if (++ch->phase < s->channel_decimation) return;
  ch->phase = 0;
  // The oldest first, at [history_at].
  const float* window = history + 2 * ch->history_at;
  const float* c = s->channel_coefficients;
  float acc_re = 0, acc_im = 0;
  for (int k = 0; k < taps; k++) {
    acc_re += c[k] * window[2 * k];
    acc_im += c[k] * window[2 * k + 1];
  }
  // To exactly 8 kHz, between the last two samples: what is left after the
  // decimator is far under its rate, so a straight line between them is near enough.
  double step = s->channel_rate / CW_RATE;
  while (ch->t < 1) {
    double i = ch->prev_re + (acc_re - ch->prev_re) * ch->t;
    double q = ch->prev_im + (acc_im - ch->prev_im) * ch->t;
    i = modem_lowpass_run(&s->channel_filter, ch->zi, i);
    q = modem_lowpass_run(&s->channel_filter, ch->zq, q);
    ch->out[ch->out_n++] = (float)(i * g_skim_up_cos[ch->up] - q * g_skim_up_sin[ch->up]);
    ch->up = (ch->up + 1) % 8;
    if (ch->out_n == SKIM_OUT_BLOCK) skim_flush(ch);
    ch->t += step;
  }
  ch->t -= 1;
  ch->prev_re = acc_re;
  ch->prev_im = acc_im;
}

static void skim_front_sample(Skim* s, double re, double im, ModemEmit* emit) {
  s->front_frames++;
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    if (s->channels[i].used) skim_channel_sample(s, &s->channels[i], re, im);
  }
  s->fft_in[s->fft_filled].r = (float)(re * s->hann[s->fft_filled]);
  s->fft_in[s->fft_filled].i = (float)(im * s->hann[s->fft_filled]);
  if (++s->fft_filled == s->fft_size) {
    s->fft_filled = 0;
    kiss_fft(s->fft, s->fft_in, s->fft_out);
    for (int k = 0; k < s->fft_size; k++) s->power[k] += (double)s->fft_out[k].r * s->fft_out[k].r + (double)s->fft_out[k].i * s->fft_out[k].i;
    s->power_count++;
  }
  if (++s->since_search >= s->search_every) {
    s->since_search = 0;
    skim_search(s, emit);
  }
}

static void skim_process(void* self, const float* iq, int n, int64_t first, ModemEmit* emit) {
  Skim* s = (Skim*)self;
  if (s->dirty) {
    s->input_frame = first;
    skim_reset(s, emit);
  }
  if (!s->reading) return;
  for (int i = 0; i < n; i++) {
    s->input_frame = first + i;
    double re = iq[2 * i] * s->front_re - iq[2 * i + 1] * s->front_im;
    double im = iq[2 * i] * s->front_im + iq[2 * i + 1] * s->front_re;
    double front_re = s->front_re * s->front_step_re - s->front_im * s->front_step_im;
    s->front_im = s->front_re * s->front_step_im + s->front_im * s->front_step_re;
    s->front_re = front_re;
    if (((first + i) & 1023) == 0) {
      double norm = sqrt(s->front_re * s->front_re + s->front_im * s->front_im);
      s->front_re /= norm;
      s->front_im /= norm;
      for (int c = 0; c < SKIM_MAX_CHANNELS; c++) {
        SkimChannel* ch = &s->channels[c];
        if (!ch->used) continue;
        double r = sqrt(ch->rot_re * ch->rot_re + ch->rot_im * ch->rot_im);
        ch->rot_re /= r;
        ch->rot_im /= r;
      }
    }
    // Halved, stage by stage: each keeps every other of what it filters.
    int out = 1;
    for (int h = 0; h < s->halvings && out; h++) {
      SkimHalving* hv = &s->halving[h];
      hv->history[2 * hv->at] = (float)re;
      hv->history[2 * hv->at + 1] = (float)im;
      hv->at = (hv->at + 1) % SKIM_HALFBAND_TAPS;
      hv->odd = !hv->odd;
      if (hv->odd) {
        out = 0;
        break;
      }
      double acc_re = 0, acc_im = 0;
      for (int k = 0; k < SKIM_HALFBAND_TAPS; k++) {
        int at = (hv->at + k) % SKIM_HALFBAND_TAPS;
        acc_re += s->halfband[k] * hv->history[2 * at];
        acc_im += s->halfband[k] * hv->history[2 * at + 1];
      }
      re = acc_re;
      im = acc_im;
    }
    if (out) skim_front_sample(s, re, im, emit);
  }
  for (int c = 0; c < SKIM_MAX_CHANNELS; c++) {
    if (s->channels[c].used) skim_flush(&s->channels[c]);
  }
}

// Lost IQ: each channel's decoder hears of it as the CW kind does, and its
// filters start from silence; the search's half second starts again.
static void skim_gap(void* self, int64_t first, ModemEmit* emit) {
  Skim* s = (Skim*)self;
  (void)emit;
  s->input_frame = first;
  if (!s->reading) return;
  memset(s->halving, 0, sizeof s->halving);
  s->fft_filled = 0;
  s->power_count = 0;
  for (int k = 0; k < s->fft_size; k++) s->power[k] = 0;
  for (int c = 0; c < SKIM_MAX_CHANNELS; c++) {
    SkimChannel* ch = &s->channels[c];
    if (!ch->used) continue;
    skim_flush(ch);
    memset(ch->history, 0, sizeof(float) * 4 * (size_t)s->channel_taps);
    memset(ch->zi, 0, sizeof ch->zi);
    memset(ch->zq, 0, sizeof ch->zq);
    ch->phase = 0;
    ch->t = 0;
    ch->prev_re = ch->prev_im = 0;
    if (ch->rtty != NULL) rtty_gap(ch->rtty, ch->cw_frames, &ch->emit);
    else cw_gap(ch->cw, ch->cw_frames, &ch->emit);
  }
}

static const ModemIqKind g_modem_cwskim = {
    "cwskim", skim_create_cw, skim_destroy, skim_set_cw, skim_retune, skim_process, skim_gap,
};

static const ModemIqKind g_modem_rttyskim = {
    "rttyskim", skim_create_rtty, skim_destroy, skim_set, skim_retune, skim_process, skim_gap,
};
