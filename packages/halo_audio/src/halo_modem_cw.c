// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The CW modem (docs/design/modems.md § CW): on-off keying at a pitch, read
// as Morse. Part of halo_modem.c's translation unit.
//
// Each stream is one pitch: a mixer to baseband, a narrow low-pass, and the
// envelope in 4 ms blocks. A floor and a peak follower in dB set the keying
// threshold halfway between them; a key change must hold a quarter of a dot
// before it counts. Marks are dots or dashes by the dot length, which comes
// from the last sixteen marks split into the two clusters Morse makes, so a
// new station at any speed is read from its first characters. Spaces end a
// character at two dots and a word at five.
//
// The search, when asked for, finds tones between 300 and 1200 Hz that
// stand clear of the band's median and opens a stream on each.

#define CW_RATE 8000
#define CW_BLOCK 32  // samples: 4 ms, one envelope reading
#define CW_BLOCK_MS 4.0
#define CW_MAX_STREAMS 8
#define CW_DEFAULT_WIDTH_HZ 100.0
#define CW_FILTER_STAGES 3          // biquads: a 6th-order Butterworth, 90 dB down three widths away
#define CW_MIN_SNR_DB 10.0          // below it a stream keys nothing: noise's own peaks reach 8 dB
#define CW_LOCK_HOLD_BLOCKS 1250    // 5 s with no character: acquiring again
#define CW_FOUND_DROP_BLOCKS 3750   // 15 s with no mark: a found stream is lost
#define CW_REPORT_BLOCKS 500        // 2 s between a locked stream's figures
#define CW_SETTLE_BLOCKS 100        // 0.4 s for a new stream's floor, keying nothing
#define CW_MARKS 16                 // marks the dot length is learnt from
#define CW_HELD 48                  // keying held while a new station's speed is learnt
#define CW_FORGET_BLOCKS 750        // 3 s with no mark: the next keying may be another station
#define CW_MIN_DOT_MS 20.0          // 60 wpm
#define CW_MAX_DOT_MS 240.0         // 5 wpm
#define CW_PATTERN_MAX 8
#define CW_SEARCH_LOW_HZ 300.0
#define CW_SEARCH_STEP_HZ 10.0
#define CW_SEARCH_BINS 91           // to 1200 Hz
#define CW_SEARCH_WINDOW 512        // 64 ms, about 16 Hz apart
#define CW_SEARCH_WINDOWS 8         // averaged over half a second
#define CW_SEARCH_EVERY 2000        // samples: 250 ms
#define CW_SEARCH_RISE_DB 12.0      // above the median bin
#define CW_SEARCH_SEPARATION_HZ 60.0
#define CW_SEARCH_SHADOW_HZ 150.0   // a peak this near a much stronger one is its skirt
#define CW_SEARCH_SHADOW_DB 25.0
#define CW_PI 3.14159265358979323846

typedef struct {
  int mark;
  double ms;
  int64_t frame;  // where it began
} CwRun;

typedef struct {
  int used;
  int64_t id;
  int found;  // opened by the search, not tracked
  double hz;
  double width;
  double phase;
  double step;
  double b0[CW_FILTER_STAGES], b1[CW_FILTER_STAGES], b2[CW_FILTER_STAGES];
  double a1[CW_FILTER_STAGES], a2[CW_FILTER_STAGES];
  double zi[CW_FILTER_STAGES][2];  // each stage's state, in-phase and quadrature
  double zq[CW_FILTER_STAGES][2];
  int block_at;
  double block_power;
  int levels_ready;
  double noise_median_db;
  double noise_db;
  double signal_db;
  int key;      // the committed key
  int run;      // blocks in it, those of a change not yet committed included
  int raw_run;  // blocks the raw key has differed from it
  double marks[CW_MARKS];
  int mark_count;
  int mark_at;
  double dot_ms;
  // Until the marks show both a dot and a dash, the speed is a guess, and
  // the keying is held to be read once it is not.
  int sure;
  CwRun held[CW_HELD];
  int held_count;
  char pattern[CW_PATTERN_MAX + 1];
  int pattern_len;
  double pattern_error;  // the pattern's elements' summed timing error
  int64_t char_frame;    // where its first mark began
  int char_done;         // this space has ended a character
  int word_done;         // and a word
  int words_text;        // a character since the last word space
  int state;
  int64_t blocks;
  int64_t last_char_block;
  int64_t last_mark_block;
  int64_t last_report_block;
} CwStream;

typedef struct {
  CwStream streams[CW_MAX_STREAMS];
  double initial_wpm;
  int found_max;
  float window[CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW];  // the last half second, a ring
  int window_at;
  int64_t window_filled;
  int since_search;
  double smoothed[CW_SEARCH_BINS];
  float hann[CW_SEARCH_WINDOW];
} Cw;

static const struct {
  const char* pattern;
  const char* text;
} g_cw_table[] = {
    {".-", "A"},       {"-...", "B"},     {"-.-.", "C"},     {"-..", "D"},      {".", "E"},        {"..-.", "F"},     {"--.", "G"},
    {"....", "H"},     {"..", "I"},       {".---", "J"},     {"-.-", "K"},      {".-..", "L"},     {"--", "M"},       {"-.", "N"},
    {"---", "O"},      {".--.", "P"},     {"--.-", "Q"},     {".-.", "R"},      {"...", "S"},      {"-", "T"},        {"..-", "U"},
    {"...-", "V"},     {".--", "W"},      {"-..-", "X"},     {"-.--", "Y"},     {"--..", "Z"},     {"-----", "0"},    {".----", "1"},
    {"..---", "2"},    {"...--", "3"},    {"....-", "4"},    {".....", "5"},    {"-....", "6"},    {"--...", "7"},    {"---..", "8"},
    {"----.", "9"},    {".-.-.-", "."},   {"--..--", ","},   {"..--..", "?"},   {"-..-.", "/"},    {"-...-", "="},    {".-.-.", "<AR>"},
    {"...-.-", "<SK>"}, {"-.--.", "<KN>"}, {"-....-", "-"},   {".----.", "'"},   {"---...", ":"},   {".-..-.", "\""},  {".--.-.", "@"},
    {"-.--.-", ")"},   {"........", "<HH>"},
};

static const char* cw_lookup(const char* pattern) {
  for (size_t i = 0; i < sizeof g_cw_table / sizeof g_cw_table[0]; i++) {
    if (strcmp(g_cw_table[i].pattern, pattern) == 0) return g_cw_table[i].text;
  }
  return NULL;
}

static double cw_clamp(double v, double lo, double hi) { return v < lo ? lo : v > hi ? hi : v; }

static double cw_wpm(const CwStream* st) { return 1200.0 / st->dot_ms; }

static double cw_snr(const CwStream* st) { return st->levels_ready ? st->signal_db - st->noise_db : NAN; }

static void cw_report(CwStream* st, ModemEmit* emit) {
  int locked = st->state == MODEM_STREAM_LOCKED;
  modem_emit_stream(emit, st->id, st->state, st->hz, st->width, locked ? cw_snr(st) : NAN, locked ? cw_wpm(st) : NAN);
  st->last_report_block = st->blocks;
}

static void cw_tune(CwStream* st, double hz) {
  st->hz = cw_clamp(hz, 100.0, CW_RATE * 0.45);
  st->step = 2 * CW_PI * st->hz / CW_RATE;
}

static void cw_open(Cw* cw, CwStream* st, int64_t id, double hz, double width, int found) {
  memset(st, 0, sizeof *st);
  st->used = 1;
  st->id = id;
  st->found = found;
  st->width = width > 0 ? cw_clamp(width, 20.0, 1000.0) : CW_DEFAULT_WIDTH_HZ;
  cw_tune(st, hz);
  // A low-pass at the half width, on the baseband either side of the pitch.
  static const double q[CW_FILTER_STAGES] = {0.51763809, 0.70710678, 1.93185165};
  double w0 = 2 * CW_PI * (st->width / 2) / CW_RATE;
  for (int f = 0; f < CW_FILTER_STAGES; f++) {
    double alpha = sin(w0) / (2 * q[f]), a0 = 1 + alpha;
    st->b0[f] = (1 - cos(w0)) / 2 / a0;
    st->b1[f] = (1 - cos(w0)) / a0;
    st->b2[f] = st->b0[f];
    st->a1[f] = -2 * cos(w0) / a0;
    st->a2[f] = (1 - alpha) / a0;
  }
  st->dot_ms = 1200.0 / cw->initial_wpm;
  st->state = MODEM_STREAM_ACQUIRING;
}

static void cw_close(CwStream* st, ModemEmit* emit) {
  st->state = MODEM_STREAM_LOST;
  cw_report(st, emit);
  st->used = 0;
}

static void cw_search_restart(Cw* cw) {
  cw->window_at = 0;
  cw->window_filled = 0;
  cw->since_search = 0;
  memset(cw->smoothed, 0, sizeof cw->smoothed);
}

static void* cw_create(void) {
  Cw* cw = (Cw*)calloc(1, sizeof(Cw));
  if (cw == NULL) return NULL;
  cw->initial_wpm = 20;
  for (int i = 0; i < CW_SEARCH_WINDOW; i++) cw->hann[i] = (float)(0.5 - 0.5 * cos(2 * CW_PI * i / (CW_SEARCH_WINDOW - 1)));
  return cw;
}

static void cw_destroy(void* self) { free(self); }

static int cw_set(void* self, const char* key, double value) {
  Cw* cw = (Cw*)self;
  if (strcmp(key, "wpm") == 0) {
    if (cw != NULL) cw->initial_wpm = cw_clamp(value, 5, 60);
    return 0;
  }
  if (strcmp(key, "search") == 0) {
    if (cw == NULL) return 0;
    int was = cw->found_max;
    cw->found_max = (int)cw_clamp(value, 0, CW_MAX_STREAMS);
    // The window stops filling while the search is off: started again, it
    // would read what was heard when it last ran as if it were now.
    if (was == 0 && cw->found_max > 0) cw_search_restart(cw);
    return 0;
  }
  return -1;
}

static void cw_track(void* self, int64_t stream, double hz, double width, ModemEmit* emit) {
  Cw* cw = (Cw*)self;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    if (cw->streams[i].used) continue;
    cw_open(cw, &cw->streams[i], stream, hz, width, 0);
    cw_report(&cw->streams[i], emit);
    return;
  }
  // No room: lost from the start, so the caller hears what became of it.
  modem_emit_stream(emit, stream, MODEM_STREAM_LOST, hz, width, NAN, NAN);
}

static void cw_untrack(void* self, int64_t stream, ModemEmit* emit) {
  Cw* cw = (Cw*)self;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    if (cw->streams[i].used && cw->streams[i].id == stream) cw_close(&cw->streams[i], emit);
  }
}

// The dot length the last marks say, split at the widest gap between their
// sorted lengths when that gap is a dash's to a dot's; with no such gap they
// are all one kind, and [split] is left 0.
static double cw_learn_dot(const CwStream* st, int* split_found) {
  double sorted[CW_MARKS];
  int n = st->mark_count;
  memcpy(sorted, st->marks, sizeof(double) * (size_t)n);
  for (int i = 1; i < n; i++) {
    for (int j = i; j > 0 && sorted[j - 1] > sorted[j]; j--) {
      double t = sorted[j];
      sorted[j] = sorted[j - 1];
      sorted[j - 1] = t;
    }
  }
  int split = -1;
  double widest = 1.7;
  for (int i = 1; i < n; i++) {
    double ratio = sorted[i] / sorted[i - 1];
    if (ratio >= widest) {
      widest = ratio;
      split = i;
    }
  }
  *split_found = split >= 0;
  if (split < 0) {
    // One kind only: dots if they sit nearer one dot than three.
    double mean = 0;
    for (int i = 0; i < n; i++) mean += sorted[i];
    mean /= n;
    return mean < 2 * st->dot_ms ? mean : mean / 3;
  }
  double dots = 0, dashes = 0;
  for (int i = 0; i < split; i++) dots += sorted[i];
  for (int i = split; i < n; i++) dashes += sorted[i];
  return (dots + dashes / 3) / n;
}

static void cw_end_character(CwStream* st, ModemEmit* emit) {
  st->pattern[st->pattern_len] = '\0';
  const char* text = cw_lookup(st->pattern);
  if (text != NULL) {
    double timing = cw_clamp(1 - st->pattern_error / st->pattern_len, 0, 1);
    double level = cw_clamp((cw_snr(st) - CW_MIN_SNR_DB) / 12, 0, 1);
    if (st->state != MODEM_STREAM_LOCKED) {
      st->state = MODEM_STREAM_LOCKED;
      cw_report(st, emit);
    }
    modem_emit_text(emit, st->id, text, 1, st->char_frame, cw_snr(st), timing * (0.6 + 0.4 * level), cw_wpm(st));
    st->words_text = 1;
    st->last_char_block = st->blocks;
  }
  st->pattern_len = 0;
  st->pattern_error = 0;
}

static void cw_add_element(CwStream* st, double ms, int64_t frame) {
  if (st->pattern_len >= CW_PATTERN_MAX) {
    // No character is this long: whatever this was, it is not one.
    st->pattern_len = 0;
    st->pattern_error = 0;
    return;
  }
  if (st->pattern_len == 0) st->char_frame = frame;
  double ratio = ms / st->dot_ms;
  int dash = ratio >= 2;
  st->pattern[st->pattern_len++] = dash ? '-' : '.';
  st->pattern_error += cw_clamp(fabs(dash ? ratio / 3 - 1 : ratio - 1), 0, 1);
}

// A space of [ms], begun at [frame], read at the dot length: the end of a
// character at two dots, and of a word at five.
static void cw_add_space(CwStream* st, double ms, int64_t frame, ModemEmit* emit) {
  if (st->pattern_len > 0 && ms >= 2 * st->dot_ms) cw_end_character(st, emit);
  if (st->words_text && ms >= 5 * st->dot_ms) {
    modem_emit_text(emit, st->id, " ", 1, frame, cw_snr(st), NAN, cw_wpm(st));
    st->words_text = 0;
  }
}

// What was held, read at the dot length now learnt.
static void cw_replay(CwStream* st, ModemEmit* emit) {
  for (int i = 0; i < st->held_count; i++) {
    CwRun* r = &st->held[i];
    if (r->mark) cw_add_element(st, r->ms, r->frame);
    else cw_add_space(st, r->ms, r->frame, emit);
  }
  st->held_count = 0;
}

static void cw_hold(CwStream* st, int mark, double ms, int64_t frame) {
  if (st->held_count < CW_HELD) st->held[st->held_count++] = (CwRun){mark, ms, frame};
}

static void cw_end_mark(CwStream* st, double ms, int64_t frame, ModemEmit* emit) {
  st->last_mark_block = st->blocks;
  // Longer than a dash at the slowest speed read, or, once the speed is
  // known, than a slow dash at it: a carrier or a tune, not Morse. Learnt
  // as a mark, a tune before a station's first call would set its speed
  // to the slowest there is.
  if (ms > 3 * CW_MAX_DOT_MS || (ms > 6 * st->dot_ms && st->mark_count >= 4)) {
    st->pattern_len = 0;
    st->pattern_error = 0;
    st->held_count = 0;
    return;
  }
  st->marks[st->mark_at] = ms;
  st->mark_at = (st->mark_at + 1) % CW_MARKS;
  if (st->mark_count < CW_MARKS) st->mark_count++;
  int split = 0;
  st->dot_ms = cw_clamp(cw_learn_dot(st, &split), CW_MIN_DOT_MS, CW_MAX_DOT_MS);
  if (st->sure) {
    cw_add_element(st, ms, frame);
    return;
  }
  cw_hold(st, 1, ms, frame);
  if (split || st->held_count >= CW_HELD) {
    st->sure = split;
    cw_replay(st, emit);
  }
}

// The speed learnt so far: the next keying may be another station's.
static void cw_forget(Cw* cw, CwStream* st) {
  st->sure = 0;
  st->mark_count = 0;
  st->mark_at = 0;
  st->dot_ms = 1200.0 / cw->initial_wpm;
}

// One 4 ms reading, [power] its mean square, ending at [frame].
static void cw_block(Cw* cw, CwStream* st, double power, int64_t frame, ModemEmit* emit) {
  // Digital silence reads as a floor far under any receiver's noise.
  double p = 10 * log10(power + 1e-10);
  st->blocks++;
  if (!st->levels_ready) {
    st->noise_median_db = st->signal_db = p;
    st->levels_ready = 1;
  }
  // The floor is the noise's median between marks, 0.1 dB a block either
  // way, read as its mean: noise's power is spread exponentially, its mean
  // 1.6 dB over its median. A median holds against the tail a mark leaves
  // in the filter, which a mean would take as noise; its dips are no floor
  // either, which a minimum would follow, and then read noise's own peaks
  // as keying. A steady carrier sinks into it over many seconds.
  int settling = st->blocks <= CW_SETTLE_BLOCKS;
  double step = settling ? 1.0 : st->key ? 0.002 : 0.1;
  st->noise_median_db += p > st->noise_median_db ? step : -step;
  st->noise_db = st->noise_median_db + 1.6;
  // The peak follows only what stands clear of the floor.
  if (p > st->signal_db && p > st->noise_db + CW_MIN_SNR_DB) st->signal_db += 0.3 * (p - st->signal_db);
  else if (st->key && p > st->noise_db + CW_MIN_SNR_DB) st->signal_db += 0.05 * (p - st->signal_db);
  else st->signal_db += 0.002 * (st->noise_db - st->signal_db);
  // Half the peak's amplitude, where the filter's rise and fall are timed
  // alike; on a weak signal, halfway to the floor.
  double snr = st->signal_db - st->noise_db;
  double middle = st->signal_db - (snr / 2 < 6 ? snr / 2 : 6);
  double hysteresis = cw_clamp(snr * 0.1, 0, 1);
  int raw = !settling && snr >= CW_MIN_SNR_DB && (st->key ? p > middle - hysteresis : p > middle + hysteresis);

  int settle = (int)(0.25 * st->dot_ms / CW_BLOCK_MS);
  if (settle < 1) settle = 1;
  st->run++;
  if (raw != st->key) {
    if (++st->raw_run >= settle) {
      double ended_ms = (st->run - st->raw_run) * CW_BLOCK_MS;
      int64_t began = frame - (int64_t)st->run * CW_BLOCK;
      if (st->key) {
        cw_end_mark(st, ended_ms, began, emit);
      } else {
        if (!st->sure && st->held_count > 0) cw_hold(st, 0, ended_ms, began);
        st->char_done = 0;
        st->word_done = 0;
      }
      st->key = raw;
      st->run = st->raw_run;
      st->raw_run = 0;
    }
  } else {
    st->raw_run = 0;
  }

  if (!st->key && !st->sure && st->held_count > 0 && (st->run - st->raw_run) * CW_BLOCK_MS >= 5 * st->dot_ms) {
    // A word's end with the speed still unknown (all its marks one kind, as
    // in EE or TTT): read it at the best guess rather than hold it longer.
    cw_hold(st, 0, (st->run - st->raw_run) * CW_BLOCK_MS, frame - (int64_t)(st->run - st->raw_run) * CW_BLOCK);
    cw_replay(st, emit);
    st->char_done = 1;
    st->word_done = 1;
  }
  if (!st->key && st->sure) {
    double space_ms = (st->run - st->raw_run) * CW_BLOCK_MS;
    if (!st->char_done && st->pattern_len > 0 && space_ms >= 2 * st->dot_ms) {
      cw_end_character(st, emit);
      st->char_done = 1;
    }
    if (!st->word_done && st->words_text && space_ms >= 5 * st->dot_ms) {
      modem_emit_text(emit, st->id, " ", 1, frame, cw_snr(st), NAN, cw_wpm(st));
      st->word_done = 1;
      st->words_text = 0;
    }
  }

  if (st->state == MODEM_STREAM_LOCKED) {
    if (st->blocks - st->last_char_block > CW_LOCK_HOLD_BLOCKS) {
      st->state = MODEM_STREAM_ACQUIRING;
      cw_report(st, emit);
    } else if (st->blocks - st->last_report_block >= CW_REPORT_BLOCKS) {
      cw_report(st, emit);
    }
  }
  if (!st->key && st->mark_count > 0 && st->blocks - st->last_mark_block > CW_FORGET_BLOCKS) cw_forget(cw, st);
  if (st->found && st->blocks - st->last_mark_block > CW_FOUND_DROP_BLOCKS) cw_close(st, emit);
}

// Power at each search pitch over the last half second, Welch-averaged.
static void cw_spectrum(Cw* cw, double* power) {
  for (int b = 0; b < CW_SEARCH_BINS; b++) {
    double hz = CW_SEARCH_LOW_HZ + b * CW_SEARCH_STEP_HZ;
    double coeff = 2 * cos(2 * CW_PI * hz / CW_RATE);
    double sum = 0;
    for (int w = 0; w < CW_SEARCH_WINDOWS; w++) {
      double s1 = 0, s2 = 0;
      int start = cw->window_at + w * CW_SEARCH_WINDOW;
      for (int i = 0; i < CW_SEARCH_WINDOW; i++) {
        double x = cw->window[(start + i) % (CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW)] * cw->hann[i];
        double s = x + coeff * s1 - s2;
        s2 = s1;
        s1 = s;
      }
      sum += s1 * s1 + s2 * s2 - coeff * s1 * s2;
    }
    power[b] = sum / CW_SEARCH_WINDOWS;
  }
}

static int cw_compare_double(const void* a, const void* b) {
  double x = *(const double*)a, y = *(const double*)b;
  return x < y ? -1 : x > y ? 1 : 0;
}

static void cw_search(Cw* cw, ModemEmit* emit) {
  double power[CW_SEARCH_BINS];
  cw_spectrum(cw, power);
  for (int b = 0; b < CW_SEARCH_BINS; b++) cw->smoothed[b] = 0.5 * cw->smoothed[b] + 0.5 * power[b];
  double sorted[CW_SEARCH_BINS];
  memcpy(sorted, cw->smoothed, sizeof sorted);
  qsort(sorted, CW_SEARCH_BINS, sizeof(double), cw_compare_double);
  double median = sorted[CW_SEARCH_BINS / 2] + 1e-30;

  // The peaks that stand clear, strongest first.
  double peak_hz[CW_SEARCH_BINS], peak_db[CW_SEARCH_BINS];
  int peaks = 0;
  for (int b = 1; b < CW_SEARCH_BINS - 1; b++) {
    double s = cw->smoothed[b];
    if (s <= cw->smoothed[b - 1] || s < cw->smoothed[b + 1]) continue;
    double db = 10 * log10(s / median);
    if (db < CW_SEARCH_RISE_DB) continue;
    // Between the bins: the parabola through the peak and its neighbours, in dB.
    double l = 10 * log10(cw->smoothed[b - 1] + 1e-30), c = 10 * log10(s), r = 10 * log10(cw->smoothed[b + 1] + 1e-30);
    double denominator = l - 2 * c + r;
    double offset = denominator < 0 ? cw_clamp(0.5 * (l - r) / denominator, -0.5, 0.5) : 0;
    int at = peaks++;
    while (at > 0 && peak_db[at - 1] < db) {
      peak_hz[at] = peak_hz[at - 1];
      peak_db[at] = peak_db[at - 1];
      at--;
    }
    peak_hz[at] = CW_SEARCH_LOW_HZ + (b + offset) * CW_SEARCH_STEP_HZ;
    peak_db[at] = db;
  }

  // A peak in a much stronger one's shadow is its skirt, not a station.
  int clear[CW_SEARCH_BINS];
  for (int p = 0; p < peaks; p++) {
    clear[p] = 1;
    for (int q = 0; q < p && clear[p]; q++) {
      clear[p] = !(fabs(peak_hz[q] - peak_hz[p]) < CW_SEARCH_SHADOW_HZ && peak_db[q] - peak_db[p] > CW_SEARCH_SHADOW_DB);
    }
  }
  // Each stream claims the peak nearest it, and the nearest stream wins a
  // peak two reach: a found one follows its tone as it drifts, a tracked
  // one stays put. A peak no stream claims is another station's, however
  // near a stream that has its own; drawn to it as well, that stream would
  // settle between the two.
  int claimed[CW_SEARCH_BINS];
  for (int p = 0; p < peaks; p++) claimed[p] = -1;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used) continue;
    int nearest = -1;
    for (int p = 0; p < peaks; p++) {
      double d = fabs(st->hz - peak_hz[p]);
      if (clear[p] && d < CW_SEARCH_SEPARATION_HZ && (nearest < 0 || d < fabs(st->hz - peak_hz[nearest]))) nearest = p;
    }
    if (nearest < 0) continue;
    int other = claimed[nearest];
    if (other < 0 || fabs(st->hz - peak_hz[nearest]) < fabs(cw->streams[other].hz - peak_hz[nearest])) claimed[nearest] = i;
  }
  for (int p = 0; p < peaks; p++) {
    if (claimed[p] < 0) continue;
    CwStream* st = &cw->streams[claimed[p]];
    if (!st->found) continue;
    double was = st->hz;
    cw_tune(st, st->hz + 0.5 * (peak_hz[p] - st->hz));
    // Whoever shows the stream shows where it is.
    if (fabs(st->hz - was) >= 1) cw_report(st, emit);
  }

  for (int p = 0; p < peaks; p++) {
    if (!clear[p] || claimed[p] >= 0) continue;
    int found = 0;
    CwStream* free_slot = NULL;
    for (int i = 0; i < CW_MAX_STREAMS; i++) {
      if (cw->streams[i].used && cw->streams[i].found) found++;
      if (!cw->streams[i].used && free_slot == NULL) free_slot = &cw->streams[i];
    }
    if (found >= cw->found_max || free_slot == NULL) break;
    cw_open(cw, free_slot, modem_new_stream_id(emit), peak_hz[p], CW_DEFAULT_WIDTH_HZ, 1);
    free_slot->last_mark_block = 0;
    cw_report(free_slot, emit);
  }
}

static void cw_process(void* self, const float* x, int n, int64_t first, ModemEmit* emit) {
  Cw* cw = (Cw*)self;
  // A search turned down drops the streams past its new number.
  int found = 0;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (st->used && st->found && ++found > cw->found_max) cw_close(st, emit);
  }
  for (int k = 0; k < n; k++) {
    double s = x[k];
    for (int i = 0; i < CW_MAX_STREAMS; i++) {
      CwStream* st = &cw->streams[i];
      if (!st->used) continue;
      double in_i = s * cos(st->phase), in_q = -s * sin(st->phase);
      st->phase += st->step;
      if (st->phase > 2 * CW_PI) st->phase -= 2 * CW_PI;
      for (int f = 0; f < CW_FILTER_STAGES; f++) {
        // Transposed direct form II.
        double out_i = st->b0[f] * in_i + st->zi[f][0];
        st->zi[f][0] = st->b1[f] * in_i - st->a1[f] * out_i + st->zi[f][1];
        st->zi[f][1] = st->b2[f] * in_i - st->a2[f] * out_i;
        double out_q = st->b0[f] * in_q + st->zq[f][0];
        st->zq[f][0] = st->b1[f] * in_q - st->a1[f] * out_q + st->zq[f][1];
        st->zq[f][1] = st->b2[f] * in_q - st->a2[f] * out_q;
        in_i = out_i;
        in_q = out_q;
      }
      // Twice the baseband's mean square: a tone's own mean square.
      st->block_power += 2 * (in_i * in_i + in_q * in_q);
      if (++st->block_at == CW_BLOCK) {
        cw_block(cw, st, st->block_power / CW_BLOCK, first + k + 1, emit);
        st->block_at = 0;
        st->block_power = 0;
      }
    }
    if (cw->found_max > 0) {
      cw->window[cw->window_at] = (float)s;
      cw->window_at = (cw->window_at + 1) % (CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW);
      cw->window_filled++;
      if (++cw->since_search >= CW_SEARCH_EVERY && cw->window_filled >= CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW) {
        cw->since_search = 0;
        cw_search(cw, emit);
      }
    }
  }
}

// Lost frames: each stream's keying ends where it was, unread, and what it
// had of a word is a word; its levels and speed stay, for the same station
// is most likely still there. The search's window starts again.
static void cw_gap(void* self, int64_t first, ModemEmit* emit) {
  Cw* cw = (Cw*)self;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used) continue;
    memset(st->zi, 0, sizeof st->zi);
    memset(st->zq, 0, sizeof st->zq);
    st->block_at = 0;
    st->block_power = 0;
    st->key = 0;
    st->run = 0;
    st->raw_run = 0;
    st->held_count = 0;
    st->pattern_len = 0;
    st->pattern_error = 0;
    st->char_done = 1;
    st->word_done = 1;
    if (st->words_text) {
      modem_emit_text(emit, st->id, " ", 1, first, cw_snr(st), NAN, cw_wpm(st));
      st->words_text = 0;
    }
  }
  cw_search_restart(cw);
}

static const ModemKind g_modem_cw = {
    "cw", CW_RATE, cw_create, cw_destroy, cw_set, cw_track, cw_untrack, cw_process, cw_gap,
};
