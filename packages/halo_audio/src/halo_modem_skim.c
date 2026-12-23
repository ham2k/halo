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
// station is one, an RTTY station two, 170 Hz apart. A peak under a
// louder one's skirt is its keying's sidebands; a CW channel near enough
// to a louder one for its clicks opens held, its decoder judging its marks
// against that one's keying. Each station gets a
// channel: mixed to zero, filtered down to its own rate, narrowed to a
// kilohertz there, brought to 8 kHz, and raised by 1 kHz for a decoder of
// its own that hears nothing but that one station: CW at a 1 kHz pitch,
// RTTY with its tones either side of it.
//
// The channels share one transform of the front end's stream, filtered by
// overlap-save: each takes only the bins around its own station, filters
// them there, and turns them back at its own low rate, so a channel costs
// what it hears, not the front end's rate. Mixing every channel at the
// front end's rate instead costs stations times that rate, and a busy band
// at a wide SDR's rate runs out of time.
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
#define SKIM_CHANNEL_PASS_HZ 2000.0  // the channelizer's: whatever it lets by, the channel's own takes out
#define SKIM_MAX_CHANNELS 64
#define SKIM_DEFAULT_CHANNELS 64
#define SKIM_FRONT_MIN_RATE 16000    // the front end's least: two of a channel's 8 kHz
#define SKIM_EDGE 0.45               // of the IQ's rate either side of its centre: past it is the radio's own filter's roll-off
#define SKIM_MAX_WIDTH_HZ 250000.0   // the widest range read; a wider one is read around its middle
#define SKIM_BIN_HZ 25.0             // the search's resolution, at most
#define SKIM_SEARCH_EVERY_S 0.25
#define SKIM_IMPULSES_PASSED 8       // searches in a row with frames unblanked: impulse noise has passed
#define SKIM_RISE_DB 12.0
#define SKIM_SEPARATION_HZ 60.0
#define SKIM_SHADOW_DB 25.0          // a peak this far under a stronger one beside it is that one's keying
#define SKIM_SKIRT_DB 50.0           // and a kilohertz off, this far under, 20 dB more a decade on: a hard key's sidebands
#define SKIM_CLICK_DB 20.0           // a peak this much less under: maybe a harder key's, its marks judged
#define SKIM_SKIRT_HZ 2000.0         // past this, a CW peak under the skirt is judged, not dropped: a shaped key's sidebands are gone
#define SKIM_MAX_HELD 8              // CW channels held at once: a hard key's clicks would hold every one there is
#define SKIM_DROP_S 15.0
#define SKIM_MAX_PEAKS 256
#define SKIM_HALFBAND_TAPS 23         // 4n + 3: every other tap but the middle one is zero
#define SKIM_MAX_HALVINGS 12
#define SKIM_OUT_BLOCK 256
#define SKIM_CHANNEL_BINS 128         // a channel's share of the transform, and its inverse's size
#define SKIM_CHANNEL_OVERLAP 16       // of a channel's samples, each block's first: what the filter has not yet filled
#define SKIM_BLANK_OVER 16.0          // a sample this many times the reference's power is a crash's
#define SKIM_BLANK_STATION_S 0.002    // over for this long, and a tone: a station keyed hard, not a crash's impulse
#define SKIM_BLANK_TONE 0.5           // a run a tone: each sample this like the one before, in power
#define SKIM_BLANK_LONGEST_S 0.05     // over for this long, a tone or not: no crash's
#define SKIM_BLANK_SUDDEN_S 0.0002    // and of the power just before it: a station rising over its key's edge is seldom over that
#define SKIM_BLANK_RISE_S 0.05        // the reference's time to follow the loudest signal up
#define SKIM_BLANK_FALL_S 3.0         // and down, holding through a station's pauses

typedef struct {
  float history[4 * SKIM_HALFBAND_TAPS];  // complex, each sample twice: [taps] apart, so the window is one run
  int at;
  int odd;
} SkimHalving;

typedef struct {
  int used;
  int64_t id;
  double hz;                        // the carrier, the radio's
  int bin;                          // the transform's bin nearest its middle, from the front end's zero
  double rot_re, rot_im;            // the mixer that puts its middle at zero, at its next sample
  double step_re, step_im;          // the mixer's turn from one of its samples to the next
  double t;                         // the next 8 kHz output's place between the last two of its samples
  double prev_re, prev_im;
  double zi[CW_FILTER_STAGES][2], zq[CW_FILTER_STAGES][2];
  int up;                           // the pitch's eighth: 1 kHz at 8 kHz turns an eighth a sample
  float out[SKIM_OUT_BLOCK];
  int out_n;
  int64_t cw_frames;
  double last_seen_s;
  double db;   // its station's peak over the range's median, at the last search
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
  double min_snr_db;  // its decoders' least SNR; 0, their own
  double wpm;
  double wpm_low, wpm_high;  // the CW kind's normal range; 0, around [wpm]
  int dirty;

  // What the IQ is.
  int rate;
  double center_hz;
  int64_t input_frame;

  // The noise blanker, at the IQ's own rate.
  double blank_reference;  // power, following the band's
  double blank_recent;     // power, following the last fraction of a ms
  int blank_length;        // samples over in a row
  double blank_power;      // theirs, summed
  double blank_lag_re, blank_lag_im;  // and each times the one before, conjugated
  double blank_last_re, blank_last_im;
  int blank_station;       // samples over in a row, a tone, that are a station's
  int blank_longest;       // and a tone or not
  double blank_rise, blank_fall, blank_sudden;  // each reference's step towards a sample

  // The range read, as it fits the IQ; none when it does not.
  int reading;
  double lo_hz, hi_hz, mid_hz;
  int front_rate;
  int halvings;
  double front_re, front_im, front_step_re, front_step_im;
  SkimHalving halving[SKIM_MAX_HALVINGS];
  float halfband[SKIM_HALFBAND_TAPS];
  int64_t front_frames;

  // The channels: [channel_rate], at least 8 kHz where the front end is,
  // is the front end's over [channel_decimation], a power of two. The
  // transform is [SKIM_CHANNEL_BINS] times that, and moves on by all but
  // [channel_overlap] of it, the filter's length.
  int channel_decimation;
  double channel_rate;
  int channel_size;
  int channel_overlap;
  kiss_fft_cfg channel_fft;
  kiss_fft_cfg channel_ifft;
  kiss_fft_cpx* channel_in;        // the stream's last [channel_size], the oldest first
  kiss_fft_cpx* channel_spectrum;
  int channel_filled;
  kiss_fft_cpx channel_response[SKIM_CHANNEL_BINS];  // the filter at a channel's bins, in the inverse's order, over the transform's size
  kiss_fft_cpx channel_turn[SKIM_CHANNEL_BINS];      // a turn in [SKIM_CHANNEL_BINS] steps
  kiss_fft_cpx channel_bins[SKIM_CHANNEL_BINS];
  kiss_fft_cpx channel_out[SKIM_CHANNEL_BINS];
  ModemLowpass channel_filter;
  SkimChannel channels[SKIM_MAX_CHANNELS];

  // The search.
  int fft_size;
  kiss_fft_cfg fft;
  kiss_fft_cpx* fft_in;
  kiss_fft_cpx* fft_out;
  float* hann;
  int fft_filled;
  int fft_blanked;   // the frame filling holds a sample blanked
  double* power;     // summed since the last search, bin by bin
  int power_count;
  double* holed;     // and of the frames with a hole blanked in them
  int holed_count;
  int impulses;      // the last search had none but frames with a hole blanked in them
  int unholed;       // searches in a row since that had some without
  double* smoothed;
  double* sorted;
  int since_search;
  int search_every;

  char* hint;  // the words each CW channel reads more readily, or NULL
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
  free(s->holed);
  free(s->smoothed);
  free(s->sorted);
  free(s->channel_fft);
  free(s->channel_ifft);
  free(s->channel_in);
  free(s->channel_spectrum);
  s->fft = NULL;
  s->fft_in = s->fft_out = NULL;
  s->hann = NULL;
  s->power = s->holed = s->smoothed = s->sorted = NULL;
  s->channel_fft = s->channel_ifft = NULL;
  s->channel_in = s->channel_spectrum = NULL;
}

static void skim_destroy(void* self) {
  Skim* s = (Skim*)self;
  skim_free_search(s);
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    free(s->channels[i].cw);
    free(s->channels[i].rtty);
  }
  free(s->hint);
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
  if (strcmp(key, "min_snr") == 0) {
    if (s == NULL) return 0;
    s->min_snr_db = value;
    for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
      if (!s->channels[i].used) continue;
      if (s->channels[i].cw != NULL) cw_set(s->channels[i].cw, "min_snr", value);
      if (s->channels[i].rtty != NULL) rtty_set(s->channels[i].rtty, "min_snr", value);
    }
    return 0;
  }
  return -1;
}

static int skim_set_cw(void* self, const char* key, double value) {
  if (strcmp(key, "wpm") == 0) {
    if (self != NULL) ((Skim*)self)->wpm = cw_clamp(value, 5, 60);
    return 0;
  }
  if (strcmp(key, "wpm_low") == 0 || strcmp(key, "wpm_high") == 0) {
    if (self != NULL) *(key[4] == 'l' ? &((Skim*)self)->wpm_low : &((Skim*)self)->wpm_high) = value > 0 ? cw_clamp(value, 5, 60) : 0;
    return 0;
  }
  return skim_set(self, key, value);
}

static void skim_report(Skim* s, SkimChannel* ch) {
  if (s->rtty) rtty_report(&ch->rtty->streams[0], &ch->emit);
  else cw_report(&ch->cw->streams[0], &ch->emit);
}

// A CW channel's stream its decoder closed on clicks has said all it will.
static void skim_close_channel(Skim* s, SkimChannel* ch) {
  if (s->rtty) rtty_close(&ch->rtty->streams[0], &ch->emit);
  else if (ch->cw->streams[0].used) cw_close(&ch->cw->streams[0], &ch->emit);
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
  double offset = (s->rtty ? hz - RTTY_SHIFT_HZ / 2 : hz) - s->mid_hz;
  ch->bin = (int)lround(offset * s->channel_size / s->front_rate);
  skim_step(-offset * s->channel_decimation, s->front_rate, &ch->step_re, &ch->step_im);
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
  // A new range, or the IQ moved, is searched afresh.
  if (s->impulses) modem_emit_impulses(emit, s->impulses = 0);
  s->unholed = 0;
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
  // An IQ slower than twice the channelizer's pass holds no channel: its
  // filters, designed past their rate's half, would run away.
  if (to - from < 2 * SKIM_SEPARATION_HZ + (s->rtty ? RTTY_SHIFT_HZ : 0) || s->rate < 2 * SKIM_CHANNEL_PASS_HZ) {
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
  s->blank_reference = 0;
  s->blank_length = 0;
  s->blank_last_re = s->blank_last_im = 0;
  s->blank_station = (int)(SKIM_BLANK_STATION_S * s->rate);
  s->blank_longest = (int)(SKIM_BLANK_LONGEST_S * s->rate);
  s->blank_rise = 1 / (SKIM_BLANK_RISE_S * s->rate);
  s->blank_fall = 1 / (SKIM_BLANK_FALL_S * s->rate);
  s->blank_sudden = fmin(1, 1 / (SKIM_BLANK_SUDDEN_S * s->rate));

  int d = 1;
  while (rate / (2 * d) >= CW_RATE) d *= 2;
  s->channel_decimation = d;
  s->channel_rate = (double)rate / d;
  s->channel_size = SKIM_CHANNEL_BINS * d;
  s->channel_overlap = SKIM_CHANNEL_OVERLAP * d;
  s->channel_fft = kiss_fft_alloc(s->channel_size, 0, NULL, NULL);
  s->channel_ifft = kiss_fft_alloc(SKIM_CHANNEL_BINS, 1, NULL, NULL);
  s->channel_in = (kiss_fft_cpx*)calloc((size_t)s->channel_size, sizeof(kiss_fft_cpx));
  s->channel_spectrum = (kiss_fft_cpx*)calloc((size_t)s->channel_size, sizeof(kiss_fft_cpx));
  int size = 1;
  while ((double)rate / size > SKIM_BIN_HZ) size *= 2;
  s->fft_size = size;
  s->fft = kiss_fft_alloc(size, 0, NULL, NULL);
  s->fft_in = (kiss_fft_cpx*)calloc((size_t)size, sizeof(kiss_fft_cpx));
  s->fft_out = (kiss_fft_cpx*)calloc((size_t)size, sizeof(kiss_fft_cpx));
  s->hann = (float*)calloc((size_t)size, sizeof(float));
  s->power = (double*)calloc((size_t)size, sizeof(double));
  s->holed = (double*)calloc((size_t)size, sizeof(double));
  s->smoothed = (double*)calloc((size_t)size, sizeof(double));
  s->sorted = (double*)calloc((size_t)size, sizeof(double));
  if (s->channel_fft == NULL || s->channel_ifft == NULL || s->channel_in == NULL || s->channel_spectrum == NULL || s->fft == NULL ||
      s->fft_in == NULL || s->fft_out == NULL || s->hann == NULL || s->power == NULL || s->holed == NULL || s->smoothed == NULL || s->sorted == NULL) {
    skim_free_search(s);
    return;
  }
  for (int i = 0; i < size; i++) s->hann[i] = (float)(0.5 - 0.5 * cos(2 * MODEM_PI * i / (size - 1)));
  // The channels' low-pass, a Blackman-windowed sinc as long as the overlap
  // allows, taken to the transform's bins. Past a channel's own bins it is
  // far down already, so the bins a channel leaves out cut nothing it passes.
  int taps = s->channel_overlap + 1, n = s->channel_size;
  double cutoff = SKIM_CHANNEL_PASS_HZ / rate, sum = 0;
  for (int i = 0; i < taps; i++) {
    int k = i - taps / 2;
    double sinc = k == 0 ? 2 * cutoff : sin(2 * MODEM_PI * cutoff * k) / (MODEM_PI * k);
    double w = 0.42 - 0.5 * cos(2 * MODEM_PI * i / (taps - 1)) + 0.08 * cos(4 * MODEM_PI * i / (taps - 1));
    s->channel_in[i].r = (float)(sinc * w);
    sum += sinc * w;
  }
  kiss_fft(s->channel_fft, s->channel_in, s->channel_spectrum);
  for (int q = 0; q < SKIM_CHANNEL_BINS; q++) {
    int j = q < SKIM_CHANNEL_BINS / 2 ? q : q - SKIM_CHANNEL_BINS;
    kiss_fft_cpx h = s->channel_spectrum[(j + n) % n];
    s->channel_response[q].r = (float)(h.r / sum / n);
    s->channel_response[q].i = (float)(h.i / sum / n);
    s->channel_turn[q].r = (float)cos(2 * MODEM_PI * q / SKIM_CHANNEL_BINS);
    s->channel_turn[q].i = (float)sin(2 * MODEM_PI * q / SKIM_CHANNEL_BINS);
  }
  memset(s->channel_in, 0, sizeof(kiss_fft_cpx) * (size_t)n);
  s->channel_filled = s->channel_overlap;
  // At the channel's own rate: [SKIM_CUTOFF_HZ] in its turns per sample.
  modem_lowpass(&s->channel_filter, CW_FILTER_STAGES, SKIM_CUTOFF_HZ * d, rate);
  s->fft_filled = 0;
  s->fft_blanked = 0;
  s->power_count = s->holed_count = 0;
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

// A CW channel opened [held] says nothing until its decoder judges its
// marks its own station's, not a louder channel's clicks.
static SkimChannel* skim_open_channel(Skim* s, double hz, double db, int held, ModemEmit* emit) {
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
  memset(ch, 0, sizeof *ch);
  ch->cw = cw;
  ch->rtty = rtty;
  if (cw != NULL) {
    cw->skimmed = 1;
    cw->initial_wpm = s->wpm;
    cw->wpm_low = s->wpm_low;
    cw->wpm_high = s->wpm_high;
  }
  if (cw != NULL) cw_set(cw, "min_snr", s->min_snr_db);
  if (cw != NULL && s->hint != NULL) cw_hint(cw, s->hint);
  if (rtty != NULL) rtty_set(rtty, "min_snr", s->min_snr_db);
  // The channel keeps the air's order: the mark, higher on the air, is the
  // higher tone, as an upper sideband hears it.
  if (rtty != NULL) rtty->reverse = 1;
  ch->used = 1;
  ch->rot_re = 1;
  ch->emit.modem = emit->modem;
  // Its first sample is the block's first, already in: that far back.
  ch->emit.frame_base = s->input_frame - (int64_t)(s->channel_filled - s->channel_overlap) * (1 << s->halvings);
  ch->emit.frame_scale = (double)s->rate / CW_RATE;
  skim_tune_channel(s, ch, hz);
  ch->last_seen_s = skim_now_s(s);
  ch->db = db;
  ch->id = modem_new_stream_id(emit);
  if (rtty != NULL) rtty_open(rtty, &rtty->streams[0], ch->id, SKIM_RTTY_MARK_HZ, 0);
  else cw_open(cw, &cw->streams[0], ch->id, SKIM_PITCH_HZ, 0, 0);
  if (cw != NULL && held) cw->streams[0].quiet = cw->streams[0].click_louder = 1;
  skim_report(s, ch);
  return ch;
}

// How far under a station its keying's sidebands may stand [hz] from it.
// Hard keying's fall away 20 dB a decade: a peak further under is one of
// them, or a station as deeply buried in them.
static double skim_skirt_db(double hz) { return fmax(SKIM_SHADOW_DB, SKIM_SKIRT_DB + 20 * log10(fmax(hz, 1) / 1000)); }

// Whether a channel [o]'s station is loud enough for its keying's clicks
// to reach a channel at [hz], [db] over the range's median: one a harder
// key than the skirt's would put there.
static int skim_louder_near(const SkimChannel* o, double hz, double db) {
  return o->used && o->db - db >= fmax(CW_CLICK_DB, skim_skirt_db(fabs(o->hz - hz)) - SKIM_CLICK_DB);
}

// Each CW channel's decoder judges its marks against the loudest channels
// whose clicks reach it, each at its decoder's tick for the same moment as
// its own: a channel's first sample came from the IQ at its [frame_base].
static void skim_beside(Skim* s) {
  double ticks_per_frame = 1.0 / (CW_BLOCK * (double)s->rate / CW_RATE);
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    SkimChannel* ch = &s->channels[i];
    if (!ch->used) continue;
    const SkimChannel* loudest[CW_MAX_BESIDE];
    int n = 0;
    for (int j = 0; j < SKIM_MAX_CHANNELS; j++) {
      const SkimChannel* o = &s->channels[j];
      if (o == ch || !skim_louder_near(o, ch->hz, ch->db)) continue;
      if (n == CW_MAX_BESIDE && loudest[n - 1]->db >= o->db) continue;
      int at = n < CW_MAX_BESIDE ? n++ : CW_MAX_BESIDE - 1;
      while (at > 0 && loudest[at - 1]->db < o->db) {
        loudest[at] = loudest[at - 1];
        at--;
      }
      loudest[at] = o;
    }
    ch->cw->beside_count = n;
    for (int k = 0; k < n; k++) {
      ch->cw->beside[k] = &loudest[k]->cw->streams[0];
      ch->cw->beside_offset[k] = llround((double)(ch->emit.frame_base - loudest[k]->emit.frame_base) * ticks_per_frame);
    }
  }
}

static void skim_search(Skim* s, ModemEmit* emit) {
  int size = s->fft_size;
  // Impulses come as often as the frames, from a power line or an engine's
  // ignition, when every frame since the last search had a hole blanked in
  // it. The operator is told, and told again once they have passed for a
  // while: a crash's train holes every frame for a search or two.
  if (s->power_count == 0 && s->holed_count > 0) {
    s->unholed = 0;
    if (!s->impulses) modem_emit_impulses(emit, s->impulses = 1);
  } else if (s->power_count > 0 && s->impulses && ++s->unholed >= SKIM_IMPULSES_PASSED) {
    modem_emit_impulses(emit, s->impulses = 0);
  }
  if (s->power_count == 0) {
    // The band with their splatter is better than none.
    double* clean = s->power;
    s->power = s->holed;
    s->holed = clean;
    s->power_count = s->holed_count;
  }
  memset(s->holed, 0, sizeof(double) * (size_t)size);
  s->holed_count = 0;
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

  // A peak under a stronger one's skirt is its keying's. Past
  // [SKIM_SKIRT_HZ] a CW one may be a station under a shaped key's: its
  // channel opens held, its marks judged.
  int clear[SKIM_MAX_PEAKS];
  for (int p = 0; p < peaks; p++) {
    clear[p] = 1;
    for (int q = 0; q < p && clear[p]; q++) {
      double d = fabs(peak_hz[q] - peak_hz[p]);
      clear[p] = peak_db[q] - peak_db[p] <= skim_skirt_db(d) || (!s->rtty && d >= SKIM_SKIRT_HZ);
    }
  }
  // The stations, strongest first: a CW station is a clear peak; an RTTY
  // station two, its shift apart and near each other's strength, said at
  // its mark, the higher. Two CW stations that happen to sit a shift apart
  // pair too, and their decoder never locks.
  double station_hz[SKIM_MAX_PEAKS], station_db[SKIM_MAX_PEAKS];
  int stations = 0, paired[SKIM_MAX_PEAKS] = {0};
  for (int p = 0; p < peaks; p++) {
    if (!clear[p] || paired[p]) continue;
    station_db[stations] = peak_db[p];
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
  // A channel whose decoder closed its stream on clicks is free; the search
  // may open it again, judged afresh.
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    SkimChannel* ch = &s->channels[i];
    if (ch->used && ch->cw != NULL && !ch->cw->streams[0].used) ch->used = 0;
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
    ch->db = station_db[t];
    double was = ch->hz;
    skim_tune_channel(s, ch, ch->hz + 0.5 * (station_hz[t] - ch->hz));
    if (fabs(ch->hz - was) >= 1) skim_report(s, ch);
  }
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) {
    SkimChannel* ch = &s->channels[i];
    if (ch->used && now - ch->last_seen_s > SKIM_DROP_S) skim_close_channel(s, ch);
  }
  int held_count = 0;
  for (int i = 0; i < SKIM_MAX_CHANNELS; i++) held_count += s->channels[i].used && s->channels[i].cw != NULL && s->channels[i].cw->streams[0].quiet;
  for (int t = 0; t < stations; t++) {
    if (claimed[t] >= 0) continue;
    // Within a channel's reach, it is that channel's to hear, beside the
    // station it claimed: a second channel there reads the same signal.
    int in_reach = 0;
    for (int i = 0; i < SKIM_MAX_CHANNELS && !in_reach; i++) {
      in_reach = s->channels[i].used && fabs(s->channels[i].hz - station_hz[t]) < SKIM_SEPARATION_HZ;
    }
    if (in_reach) continue;
    int held = 0;
    for (int i = 0; i < SKIM_MAX_CHANNELS && !s->rtty && !held; i++) held = skim_louder_near(&s->channels[i], station_hz[t], station_db[t]);
    // A hard key's clicks, each a peak held and closed in turn, would keep
    // every channel there is: the strongest are judged, a station
    // elsewhere never waiting behind them.
    if (held && held_count >= SKIM_MAX_HELD) continue;
    if (skim_open_channel(s, station_hz[t], station_db[t], held, emit) == NULL) break;
    held_count += held;
  }
  if (!s->rtty) skim_beside(s);
}

static void skim_flush(SkimChannel* ch) {
  if (ch->out_n == 0) return;
  if (ch->rtty != NULL) rtty_process(ch->rtty, ch->out, ch->out_n, ch->cw_frames, &ch->emit);
  else cw_process(ch->cw, ch->out, ch->out_n, ch->cw_frames, &ch->emit);
  ch->cw_frames += ch->out_n;
  ch->out_n = 0;
}

// One of [ch]'s own samples, its middle at zero: narrowed, brought to
// 8 kHz, and raised to the pitch.
static void skim_channel_sample(Skim* s, SkimChannel* ch, double re, double im) {
  // Narrowed first, at its own rate: a straight line to 8 kHz from a rate
  // between 8 and 16 kHz folds what lies its rate less 8 kHz off the middle
  // onto it, only some 30 dB down, and inside the channelizer's 2 kHz that
  // is a station's neighbour.
  re = modem_lowpass_run(&s->channel_filter, ch->zi, re);
  im = modem_lowpass_run(&s->channel_filter, ch->zq, im);
  // To exactly 8 kHz, between the last two samples: what is left is far
  // under its rate, so a straight line between them is near enough.
  double step = s->channel_rate / CW_RATE;
  while (ch->t < 1) {
    double i = ch->prev_re + (re - ch->prev_re) * ch->t;
    double q = ch->prev_im + (im - ch->prev_im) * ch->t;
    ch->out[ch->out_n++] = (float)(i * g_skim_up_cos[ch->up] - q * g_skim_up_sin[ch->up]);
    ch->up = (ch->up + 1) % 8;
    if (ch->out_n == SKIM_OUT_BLOCK) skim_flush(ch);
    ch->t += step;
  }
  ch->t -= 1;
  ch->prev_re = re;
  ch->prev_im = im;
}

// A block of the front end's stream through every channel. Each takes the
// bins either side of its own, filtered, back to its own rate: that is the
// stream around its bin, filtered and decimated, at the time of the block's
// start. Its mixer, at its own rate, takes the rest of the way to its middle
// and from the block's time to the stream's, all but the turn its bin makes
// in each of its samples, which [channel_turn] gives back. Its first
// [SKIM_CHANNEL_OVERLAP] samples are the filter wrapped round, and go;
// of the rest, [outputs] are said, all of them but in a block cut short.
static void skim_channel_block(Skim* s, int outputs) {
  kiss_fft(s->channel_fft, s->channel_in, s->channel_spectrum);
  int n = s->channel_size, bins = SKIM_CHANNEL_BINS;
  for (int c = 0; c < SKIM_MAX_CHANNELS; c++) {
    SkimChannel* ch = &s->channels[c];
    if (!ch->used) continue;
    for (int q = 0; q < bins; q++) {
      int j = q < bins / 2 ? q : q - bins;
      kiss_fft_cpx x = s->channel_spectrum[((ch->bin + j) % n + n) % n], h = s->channel_response[q];
      s->channel_bins[q].r = x.r * h.r - x.i * h.i;
      s->channel_bins[q].i = x.r * h.i + x.i * h.r;
    }
    kiss_fft(s->channel_ifft, s->channel_bins, s->channel_out);
    int turn = (ch->bin % bins + bins) % bins;
    for (int m = SKIM_CHANNEL_OVERLAP; m < SKIM_CHANNEL_OVERLAP + outputs; m++) {
      kiss_fft_cpx y = s->channel_out[m], w = s->channel_turn[(turn * m) % bins];
      double re = (double)y.r * w.r - (double)y.i * w.i;
      double im = (double)y.r * w.i + (double)y.i * w.r;
      double mixed_re = re * ch->rot_re - im * ch->rot_im;
      double mixed_im = re * ch->rot_im + im * ch->rot_re;
      double rot_re = ch->rot_re * ch->step_re - ch->rot_im * ch->step_im;
      ch->rot_im = ch->rot_re * ch->step_im + ch->rot_im * ch->step_re;
      ch->rot_re = rot_re;
      skim_channel_sample(s, ch, mixed_re, mixed_im);
    }
    double norm = sqrt(ch->rot_re * ch->rot_re + ch->rot_im * ch->rot_im);
    ch->rot_re /= norm;
    ch->rot_im /= norm;
  }
  memmove(s->channel_in, s->channel_in + n - s->channel_overlap, sizeof(kiss_fft_cpx) * (size_t)s->channel_overlap);
  s->channel_filled = s->channel_overlap;
}

static void skim_front_sample(Skim* s, double re, double im, ModemEmit* emit) {
  s->front_frames++;
  s->channel_in[s->channel_filled].r = (float)re;
  s->channel_in[s->channel_filled].i = (float)im;
  if (++s->channel_filled == s->channel_size) skim_channel_block(s, SKIM_CHANNEL_BINS - SKIM_CHANNEL_OVERLAP);
  s->fft_in[s->fft_filled].r = (float)(re * s->hann[s->fft_filled]);
  s->fft_in[s->fft_filled].i = (float)(im * s->hann[s->fft_filled]);
  if (++s->fft_filled == s->fft_size) {
    s->fft_filled = 0;
    // A frame with a hole blanked in it hears each station's carrier
    // broken, its power spread across the IQ as a hard key's is: a peak
    // clear of the floor beside every loud one. The search goes without it
    // while it has frames without.
    kiss_fft(s->fft, s->fft_in, s->fft_out);
    double* sum = s->fft_blanked ? s->holed : s->power;
    for (int k = 0; k < s->fft_size; k++) sum[k] += (double)s->fft_out[k].r * s->fft_out[k].r + (double)s->fft_out[k].i * s->fft_out[k].i;
    if (s->fft_blanked) s->holed_count++;
    else s->power_count++;
    s->fft_blanked = 0;
  }
  if (++s->since_search >= s->search_every) {
    s->since_search = 0;
    skim_search(s, emit);
  }
}

// Whether the IQ's sample [re], [im] is a crash's, to be blanked: a
// lightning crash is a train of impulses, each power across the whole IQ
// far over its stations', there at once and over in a fraction of a ms.
// A station keying on rises over its key's edge, the power just before
// each sample near its own, and is blanked only when keyed hard or far
// over the band: a hole at its edge would make it a hard key's. A run over
// is judged [SKIM_BLANK_STATION_S] at a time: a tone, each sample turned
// from the one before as a carrier's is where a crash's noise is not, is a
// station, and its power is the reference after it; so is whatever is over
// for longer than a crash lasts. What is not blanked moves the reference:
// up quickly to the band's power, down slowly, so a station's pauses leave
// it where its marks put it. A sample that is no number goes too.
static int skim_blank(Skim* s, double re, double im) {
  double power = re * re + im * im;
  double last_re = s->blank_last_re, last_im = s->blank_last_im;
  s->blank_last_re = re;
  s->blank_last_im = im;
  if (!isfinite(power)) return 1;
  if (s->blank_reference <= 0) {
    // A first sample of nothing, as a quiet band's 16-bit IQ often has,
    // would put every one after it far over.
    if (power <= 0) return 0;
    s->blank_reference = s->blank_recent = power;
  }
  if (power > SKIM_BLANK_OVER * s->blank_reference && power > SKIM_BLANK_OVER * s->blank_recent) {
    if (s->blank_length++ % s->blank_station == 0) s->blank_power = s->blank_lag_re = s->blank_lag_im = 0;
    s->blank_power += power;
    s->blank_lag_re += re * last_re + im * last_im;
    s->blank_lag_im += im * last_re - re * last_im;
    if (s->blank_length % s->blank_station != 0) return 1;
    int tone = hypot(s->blank_lag_re, s->blank_lag_im) > SKIM_BLANK_TONE * s->blank_power;
    if (!tone && s->blank_length < s->blank_longest) return 1;
    s->blank_reference = s->blank_recent = s->blank_power / s->blank_station;
  }
  s->blank_length = 0;
  s->blank_reference += (power - s->blank_reference) * (power > s->blank_reference ? s->blank_rise : s->blank_fall);
  s->blank_recent += (power - s->blank_recent) * s->blank_sudden;
  return 0;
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
    double in_re = iq[2 * i], in_im = iq[2 * i + 1];
    if (skim_blank(s, in_re, in_im)) {
      in_re = in_im = 0;
      s->fft_blanked = 1;
    }
    double re = in_re * s->front_re - in_im * s->front_im;
    double im = in_re * s->front_im + in_im * s->front_re;
    double front_re = s->front_re * s->front_step_re - s->front_im * s->front_step_im;
    s->front_im = s->front_re * s->front_step_im + s->front_im * s->front_step_re;
    s->front_re = front_re;
    if (((first + i) & 1023) == 0) {
      double norm = sqrt(s->front_re * s->front_re + s->front_im * s->front_im);
      s->front_re /= norm;
      s->front_im /= norm;
    }
    // Halved, stage by stage: each keeps every other of what it filters.
    int out = 1;
    for (int h = 0; h < s->halvings && out; h++) {
      SkimHalving* hv = &s->halving[h];
      hv->history[2 * hv->at] = hv->history[2 * (hv->at + SKIM_HALFBAND_TAPS)] = (float)re;
      hv->history[2 * hv->at + 1] = hv->history[2 * (hv->at + SKIM_HALFBAND_TAPS) + 1] = (float)im;
      if (++hv->at == SKIM_HALFBAND_TAPS) hv->at = 0;
      hv->odd = !hv->odd;
      if (hv->odd) {
        out = 0;
        break;
      }
      // The oldest first, at [at]; the taps that count are the even ones, and the middle.
      const float* window = hv->history + 2 * hv->at;
      int mid = SKIM_HALFBAND_TAPS / 2;
      double acc_re = s->halfband[mid] * window[2 * mid], acc_im = s->halfband[mid] * window[2 * mid + 1];
      for (int k = 0; k < SKIM_HALFBAND_TAPS; k += 2) {
        acc_re += s->halfband[k] * window[2 * k];
        acc_im += s->halfband[k] * window[2 * k + 1];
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
// filters start from silence; the search's half second starts again. What
// came before it goes through the channels first, silence after it.
static void skim_gap(void* self, int64_t first, ModemEmit* emit) {
  Skim* s = (Skim*)self;
  (void)emit;
  s->input_frame = first;
  if (!s->reading) return;
  int pending = (s->channel_filled - s->channel_overlap + s->channel_decimation - 1) / s->channel_decimation;
  if (pending > 0) {
    memset(s->channel_in + s->channel_filled, 0, sizeof(kiss_fft_cpx) * (size_t)(s->channel_size - s->channel_filled));
    skim_channel_block(s, pending);
  }
  memset(s->halving, 0, sizeof s->halving);
  s->blank_length = 0;
  memset(s->channel_in, 0, sizeof(kiss_fft_cpx) * (size_t)s->channel_size);
  s->channel_filled = s->channel_overlap;
  s->fft_filled = 0;
  s->fft_blanked = 0;
  s->power_count = s->holed_count = 0;
  for (int k = 0; k < s->fft_size; k++) s->power[k] = s->holed[k] = 0;
  for (int c = 0; c < SKIM_MAX_CHANNELS; c++) {
    SkimChannel* ch = &s->channels[c];
    if (!ch->used) continue;
    skim_flush(ch);
    memset(ch->zi, 0, sizeof ch->zi);
    memset(ch->zq, 0, sizeof ch->zq);
    ch->t = 0;
    ch->prev_re = ch->prev_im = 0;
    if (ch->rtty != NULL) rtty_gap(ch->rtty, ch->cw_frames, &ch->emit);
    else cw_gap(ch->cw, ch->cw_frames, &ch->emit);
  }
}

static void skim_hint(void* self, const char* words) {
  Skim* s = (Skim*)self;
  size_t n = strlen(words);
  char* copy = (char*)malloc(n + 1);
  if (copy == NULL) return;
  memcpy(copy, words, n + 1);
  free(s->hint);
  s->hint = copy;
  for (int c = 0; c < SKIM_MAX_CHANNELS; c++)
    if (s->channels[c].used && s->channels[c].cw != NULL) cw_hint(s->channels[c].cw, words);
}

static const ModemIqKind g_modem_cwskim = {
    "cwskim", skim_create_cw, skim_destroy, skim_set_cw, skim_retune, skim_process, skim_gap, skim_hint,
};

static const ModemIqKind g_modem_rttyskim = {
    "rttyskim", skim_create_rtty, skim_destroy, skim_set, skim_retune, skim_process, skim_gap,
};
