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
// What the marks say of the speed is weighed against the speed a station is
// expected at ("wpm") and the range it is normally keyed in ("wpm_low",
// "wpm_high"): few marks, as from a burst of noise or a station's first
// letters, lean on the expectation, and a station's full sixteen read it at
// its own speed, inside the range or out of it. The range is no limit.
// Marks too long for Morse at the speed learnt are a carrier, until two
// come within a few characters: then the speed is wrong, and is learnt
// again from them.
//
// What a stream reads mark by mark is provisional (a text that is not
// final). At each word gap the marks and spaces since the last final word
// are read again as words, each at the speed that reads it best: every
// speed from half to twice its station's, and for a station not heard
// before every speed there is, scored by how well its marks and spaces
// fit a dot's, a dash's and the gaps' lengths by the station's fist, how
// far the speed is from the station's, and how much the text looks like
// CW: a word of the exchanges and QSOs (CQ, TEST, 5NN, TU), a word an
// extension hinted, a callsign's shape, a number. Where the words fall is
// chosen with them. A word is final once five characters follow it, or at
// a pause: read at a wrong speed, a hand fist's long letter gap is a
// word's end, and only the letters after it show it. A word's confidence is
// how far its reading outscores the others. A word all of one kind, dots
// or dashes, fits a speed three times slower as well as its own (TTT is
// S), so it is doubted unless its station's speed is known from words
// that mix them.
//
// A stream hears up to two stations taking turns, its voices, each with
// its speed, its fist's letter gap, its level, and its pitch within the
// stream. Each word goes to
// the voice it fits, or to a new one, and teaches it; each word is read at
// its own speed, so a 5NN keyed fast does not change how the rest of the
// exchange reads. Text events say which voice sent them.
//
// "shift" moves every found stream's pitch by that many Hz, as when the
// radio's dial moves under the stations; a stream moved out of the
// search's range is lost. A tracked stream stays at its pitch.
//
// The search, when asked for, finds tones between 300 and 1200 Hz that
// stand clear of the band's median and opens a stream on each. One station
// shows more than one peak (its keying's sidebands, at a fast speed), and
// two stations sit 30 Hz apart in a pile-up: what tells them apart is the
// keying. A found stream beside another narrows to keep that one out, and
// two streams near each other that key in step are one station, heard at
// the stream on its stronger peak. A stream found beside another says
// nothing until it keys apart from it, so a station's second peak never
// shows as a stream of its own.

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
#define CW_SETTLE_KEYED_DB 10.0     // the settle's median this far over its lowest fifth: a station keyed through it
#define CW_MARKS 16                 // marks the dot length is learnt from
#define CW_HELD 48                  // keying held while a new station's speed is learnt
#define CW_PEAK_HOLD_BLOCKS 200     // 0.8 s with nothing clear of the floor: the station's peak is forgotten
#define CW_FORGET_BLOCKS 750        // 3 s with no mark: the next keying may be another station
#define CW_MARK_SPREAD 0.25         // one mark's spread about its kind's length, in natural log units, once dots and dashes are told apart
#define CW_ONE_KIND_SPREAD 0.6      // and while every mark is one kind, dots or dashes, which a reading cannot tell
#define CW_SPLIT_MARKS 4            // marks before a split between dots and dashes is believed: two marks of one kind, a little apart, look like one of each
#define CW_MARKS_WEIGHED 64         // the most marks since the speed was last forgotten that weigh against the expectation
#define CW_RANGE_LOW 0.8            // with no range set, the normal range around the expected speed
#define CW_RANGE_HIGH 1.25
#define CW_TAIL_SAID 64             // characters and word spaces read mark by mark, shown at most
#define CW_TAIL_RUNS 384            // marks and spaces kept to read as words
#define CW_PAUSE_MS 1500.0          // a space this long makes what was read final
#define CW_ONE_KIND_DOUBT 0.4       // a word's confidence, scaled, while all its marks are one kind and its speed unconfirmed
#define CW_FIT_SPEEDS 24            // speeds a word is read at around its station's
#define CW_FIT_NEW_SPEEDS 32        // and for a station not heard before, 5 to 60 wpm
#define CW_FIT_SPREAD 0.3           // a mark's or space's spread about its kind's length, natural log
#define CW_FIT_GAP_SPREAD 0.3       // a word gap's, under its station's; longer is no worse
#define CW_FIT_WORD 1.5             // each word read: what keeps a word from parting for the bonuses of its pieces
#define CW_LETTER_GAP 3.0           // a letter gap, in dots, for a station not yet heard; and a loose fist's
#define CW_LETTER_LOOSE 4.2
#define CW_LETTER_LOOSE_COST 0.5    // reading a station not yet heard as a loose fist
#define CW_LETTER_FIST_MAX 5.5      // the longest letter gap a fist is learnt to have
#define CW_FIT_SPLIT 8.0            // a word gap inside a word: two words read as one
#define CW_FIT_INVALID 6.0          // a pattern that is no character
#define CW_FIT_WORD_RUNS 64         // the most marks and spaces read as one word
#define CW_FIT_BOUNDS 24            // spaces at most tried as the gaps between words
#define CW_FIT_WORD_BOUNDS 20       // and inside one word
#define CW_BOUND_DOTS 2.0           // the least a space tried as a word gap is, in dots at the quickest speed heard
#define CW_FIT_ALTS 32              // readings kept to weigh the best against
#define CW_FIT_DOUBTFUL 4           // marks and spaces read both ways, at most, at each speed
#define CW_FIT_AMBIGUOUS 1.5        // what the other way may cost more, at most, for a mark or space to be read both ways
#define CW_WORD_TEXT 48
#define CW_HOLD_CHARS 5             // characters read after a word that make it final: until then a wrong speed may still part it wrongly
#define CW_HELD_TEXT 128
#define CW_BONUS_WORD 4.0           // a word of the exchanges and QSOs
#define CW_BONUS_HINT 5.0           // a word or call an extension hinted
#define CW_BONUS_CALL 2.5           // a callsign's shape
#define CW_BONUS_NUMBER 1.0         // a number
#define CW_RANGE_SPREAD 0.25        // a new station's speed's spread past the normal range, natural log; inside it costs nothing
#define CW_VOICES 2                 // stations a stream tells apart
#define CW_VOICE_SPREAD 0.3         // a word's speed about its voice's, natural log
#define CW_VOICE_LIKE 0.15          // a new voice's speed about a voice's, natural log, that makes it that voice
#define CW_VOICE_SNR_DB 6.0         // a word's level about its voice's
#define CW_VOICE_HZ 8.0             // a word's pitch about its voice's
#define CW_NEW_VOICE 2.0            // the cost of a station not heard before, beside one that was
#define CW_CONFIRMED_MARKS 8        // marks of words mixing dots and dashes that confirm a voice's speed
#define CW_LEXICON 4096             // slots for the words known, a power of two
#define CW_MIN_DOT_MS 20.0          // 60 wpm
#define CW_MAX_DOT_MS 240.0         // 5 wpm
#define CW_PATTERN_MAX 8
#define CW_SEARCH_LOW_HZ 300.0
#define CW_SEARCH_STEP_HZ 10.0
#define CW_SEARCH_BINS 91           // to 1200 Hz
#define CW_SEARCH_HIGH_HZ (CW_SEARCH_LOW_HZ + (CW_SEARCH_BINS - 1) * CW_SEARCH_STEP_HZ)
#define CW_SEARCH_WINDOW 512        // 64 ms, about 16 Hz apart
#define CW_SEARCH_WINDOWS 8         // averaged over half a second
#define CW_SEARCH_EVERY 2000        // samples: 250 ms
#define CW_SEARCH_RISE_DB 12.0      // above the median bin
#define CW_SEARCH_SEPARATION_HZ 60.0
#define CW_SEARCH_SHADOW_HZ 150.0   // a peak this near a much stronger one is its skirt
#define CW_SEARCH_SHADOW_DB 25.0
#define CW_NEIGHBOUR_WIDTH 1.4      // a found stream's width, in its distance to the nearest other: that one 19 dB down
#define CW_MIN_FOUND_WIDTH_HZ 40.0  // the narrowest a found stream goes, its keying's own sidebands at 30 wpm
#define CW_WIDTH_STEP_HZ 5.0        // a width change less than this is not made: each one upsets the filter
#define CW_SYNC_NEAR_HZ 120.0       // streams this near may hear one station: a default width's 6th-order skirt
#define CW_SYNC_BLOCKS 1000.0       // 4 s: the keying two streams are compared over
#define CW_SYNC_ON 100.0            // blocks each must have keyed in it before they are compared
#define CW_SYNC_MARKS 4             // and Morse marks: a carrier keys every block, in step with any other
#define CW_SYNC_SAME 0.75           // of the blocks the one keying less keyed, those both did: one station, heard twice
#define CW_SYNC_APART 0.5           // at most: two stations, even both keying at once
#define CW_DROWN_DB 6.0             // a stream this much under a neighbour hears that one's station, not its own
#define CW_DROWN_AHEAD 4            // blocks a stream is read behind: a key's edge reaches a neighbour's filter as soon as its own
#define CW_DROWN_HANG 12            // and rings in it 48 ms after its own has fallen
#define CW_RING 32                  // blocks kept, past the two
#define CW_CLICK_DB 15.0            // a stream this much under another may hear its clicks
#define CW_CLICK_EDGE_DB 10.0       // a level's jump over two blocks that is a key's edge
#define CW_CLICK_BLOCKS 3           // blocks either side of a mark's start an edge may fall
#define CW_CLICK_KEEP 0.9           // each mark's weight in the count against the last's
#define CW_CLICK_MARKS 6.0          // marks counted, weighed so, before a stream is judged
#define CW_CLICK_SHORT 8            // blocks a click's mark lasts at most: a 37 wpm dot
#define CW_CLICK_RUN 4              // clicks in a row that close a stream
#define CW_CLICK_APART 0.5          // of them, clicks at most: a station of its own
#define CW_MAX_BESIDE 4             // another decoder's streams a skimmer's channel is judged against
#define CW_ABSORBED 4
#define CW_ABSORBED_BLOCKS 2500     // 10 s unseen: a peak a stream was merged from is free again
#define CW_PI 3.14159265358979323846

typedef struct {
  int mark;
  float ms;
  int64_t frame;  // where it began
  float snr;      // a mark's level, in dB: the floor still settles under a station's first words
  float hz;       // and its pitch, from the stream's
} CwRun;

// A character or word space read mark by mark, not yet final.
typedef struct {
  char text[8];
  int64_t frame;
  double snr, confidence, wpm;
} CwSaid;

// A station heard on a stream.
typedef struct {
  int id;
  double dot_ms;
  double snr;
  double hz;
  int confirmed;  // marks of words that mixed dots and dashes, at most CW_CONFIRMED_MARKS
  int64_t used;   // the block it last sent a word at
  double letter;  // its fist's gap between letters, in dots
} CwVoice;

// A word read: runs [from, to), its first a mark.
typedef struct {
  int from, to;
  double cost;
  double dot_ms;
  double confidence;
  int voice;  // a voice's index, or CW_VOICES for a new one
  double letter;  // the letter gap it was read with, in dots
  int one_kind;
  int marks;
  double snr, hz;
  char text[CW_WORD_TEXT];
} CwWord;

struct Cw;

typedef struct {
  int used;
  int64_t id;
  int found;  // opened by the search, not tracked
  // Its marks beside a much louder stream, and those that were its clicks,
  // each weighed less as more follow; the clicks in a row; whether a much
  // louder stream was beside it at its last mark; the key's last state,
  // and the tick its last mark started.
  double click_marks, click_hits;
  int click_was_key, click_run, click_louder;
  int64_t click_from;
  double hz;
  double width;
  double phase;
  double step;
  ModemLowpass filter;
  double zi[CW_FILTER_STAGES][2];  // each stage's state, in-phase and quadrature
  double zq[CW_FILTER_STAGES][2];
  int block_at;
  double block_power;
  int levels_ready;
  double noise_median_db;
  double settle_db[CW_SETTLE_BLOCKS];  // each block's level while the floor settles
  double noise_db;
  double signal_db;
  int key;      // the committed key
  int run;      // blocks in it, those of a change not yet committed included
  int raw_run;  // blocks the raw key has differed from it
  double marks[CW_MARKS];
  int mark_count;
  int marks_heard;  // since the speed was last forgotten
  int split;        // whether the last marks tell dots from dashes
  int long_marks;   // marks too long for Morse at the speed learnt, the last few characters
  int marks_since_long;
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
  // Found beside another stream, and not yet heard keying apart from it:
  // nothing it reads is said.
  int quiet;
  // Reported to the host: its state goes on being said, quiet or not, so
  // that its loss reaches the host, which drops a stream only on LOST.
  int announced;
  double ring_db[CW_RING];  // each block's power, at its tick's place
  int64_t first_tick;       // its first block's
  double block_db;          // the block being read
  int drowned;              // and a neighbour heard that far louder, then or about then
  int64_t clear_block;      // the last block that stood clear of the floor
  // Peaks of this stream's station that a stream merged into it stood on:
  // each an offset from its pitch, and the tick it was last seen at.
  double absorbed_hz[CW_ABSORBED];
  int64_t absorbed_tick[CW_ABSORBED];
  // What was read mark by mark since the last word read, provisional;
  // the marks and spaces since the last final word, the first a mark; and
  // the word read from them that is not final yet.
  CwSaid tail[CW_TAIL_SAID];
  int tail_count;
  CwRun runs[CW_TAIL_RUNS];
  int runs_count;
  char held_word[CW_HELD_TEXT];
  CwVoice voices[CW_VOICES];
  int voice_count;
  int voice_said;  // the index of the voice that sent the last word, or -1
  int next_voice;
  // The keying's level and pitch over the mark being keyed.
  double mark_snr, mark_hz;
  int mark_blocks;
  double block_hz;          // the block being read's pitch, from the stream's
  double hz_ring[CW_RING];  // each block's
  double rot_re, rot_im;    // the block's baseband rotation, summed
  double last_i, last_q;
  double fit_after_ms;  // the space after which the words are read; 0, five dots at the speed read mark by mark; infinite, read in this gap
  struct Cw* owner;
} CwStream;

// Two streams' keying over the last few seconds, in blocks: each one's
// keyed, and both's.
typedef struct {
  double on_a, on_b, both;
  double louder;  // over the blocks both keyed, by how much the first heard it louder
} CwPair;

typedef struct Cw {
  CwStream streams[CW_MAX_STREAMS];
  double initial_wpm;  // the speed a station is expected at
  double wpm_low;      // and the range one is normally keyed in; 0, around it
  double wpm_high;
  int found_max;
  float window[CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW];  // the last half second, a ring
  int window_at;
  int64_t window_filled;
  int since_search;
  double smoothed[CW_SEARCH_BINS];
  float hann[CW_SEARCH_WINDOW];
  double min_snr_db;
  CwPair pairs[CW_MAX_STREAMS][CW_MAX_STREAMS];  // [i][j], i before j
  int tick_at;    // samples into the current comparison tick
  int64_t ticks;  // comparison ticks, a block each
  double shift_hz;  // to move the found streams by, at the next samples
  // A skimmer's channel: its one stream is the skimmer's search's find, and
  // the much louder stations near it are other channels' streams, judged
  // against for clicks as its own neighbours are, each at its decoder's
  // tick less this one's.
  int skimmed;
  const CwStream* beside[CW_MAX_BESIDE];
  int64_t beside_offset[CW_MAX_BESIDE];
  int beside_count;
  // Words known: each slot a word's hash, its low bit set for one an
  // extension hinted.
  uint32_t lexicon[CW_LEXICON];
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
    {"-.--.-", ")"},   {"........", "<HH>"}, {"-...-.-", "<BK>"}, {".-...", "<AS>"}, {"...-.", "<SN>"}, {"-.-..-..", "<CL>"},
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

// --- Words ---------------------------------------------------------------------

// The words of contest exchanges and QSOs a reading earns a bonus for.
static const char* const g_cw_words[] = {
    "CQ",  "TEST", "DE",  "TU",   "5NN",  "599",  "59",  "NN",   "R",    "K",    "BK",   "KN",  "QRZ", "QRZ?", "AGN", "AGN?",
    "NR",  "NR?",  "UR",  "RST",  "73",   "GL",   "EE",  "TNX",  "QSL",  "QSO",  "POTA", "SOTA", "WWFF", "IOTA", "DX",  "OP",
    "NAME", "QTH", "ES",  "HW",   "FB",   "GM",   "GA",  "GE",   "PSE",  "SRI",  "CFM",  "OK",  "QRL?", "QRS",  "QRQ", "CL",
    "<AR>", "<SK>", "<KN>", "<BK>", "<AS>", "55N", "57N", "58N", "559", "579", "589", "?",  "TU?",  "QSY",  "UP",  "CW",   "WX",   "HR",   "FER",  "RPT", "ALL", "AA",   "B4",  "DUPE",
};

static uint32_t cw_hash(const char* w) {
  uint32_t h = 2166136261u;
  for (; *w; w++) h = (h ^ (uint8_t)*w) * 16777619u;
  return h | 2;  // never empty
}

static void cw_know(Cw* cw, const char* w, int hinted) {
  // A slot holds the hash with its lowest bit saying whether it was
  // hinted; the probing starts where cw_known's does, from the bit clear.
  uint32_t h = cw_hash(w) & ~1u;
  for (uint32_t i = h; i - h < CW_LEXICON; i++) {
    uint32_t* slot = &cw->lexicon[i & (CW_LEXICON - 1)];
    if (*slot == 0 || (*slot & ~1u) == h) {
      if (*slot == 0 || hinted) *slot = h | (hinted ? 1u : 0u);
      return;
    }
  }
}

// 0 for a word not known, 1 for one of the built-in words, 2 for one hinted.
static int cw_known(const Cw* cw, const char* w) {
  uint32_t h = cw_hash(w) & ~1u;
  for (uint32_t i = h; i - h < CW_LEXICON; i++) {
    uint32_t slot = cw->lexicon[i & (CW_LEXICON - 1)];
    if (slot == 0) return 0;
    if ((slot & ~1u) == h) return (slot & 1u) ? 2 : 1;
  }
  return 0;
}

// The built-in words and [words], separated by spaces, in place of the
// words hinted before.
static void cw_hint(void* self, const char* words) {
  Cw* cw = (Cw*)self;
  memset(cw->lexicon, 0, sizeof cw->lexicon);
  for (size_t i = 0; i < sizeof g_cw_words / sizeof g_cw_words[0]; i++) cw_know(cw, g_cw_words[i], 0);
  char w[CW_WORD_TEXT];
  int n = 0, known = 0;
  for (const char* p = words;; p++) {
    char ch = *p;
    if (ch == ' ' || ch == '\0') {
      // The lexicon's probing slows as it fills: half of it full is the most it takes.
      if (n > 0 && n < CW_WORD_TEXT && known < CW_LEXICON / 2) {
        w[n] = '\0';
        cw_know(cw, w, 1);
        known++;
      }
      n = 0;
      if (ch == '\0') break;
    } else {
      if (n < CW_WORD_TEXT - 1) w[n] = ch >= 'a' && ch <= 'z' ? (char)(ch - 'a' + 'A') : ch;
      n++;
    }
  }
}

static int cw_is_letter(char c) { return c >= 'A' && c <= 'Z'; }
static int cw_is_digit(char c) { return c >= '0' && c <= '9'; }

// A callsign's shape: its longest part between slashes a prefix of one to
// three characters with a letter in it, one or two digits, and one to four
// letters.
static int cw_is_call(const char* w) {
  const char* best = NULL;
  int best_n = 0;
  for (const char* part = w; *part;) {
    int n = 0;
    while (part[n] && part[n] != '/') n++;
    if (n > best_n) {
      best = part;
      best_n = n;
    }
    part += n;
    if (*part == '/') part++;
  }
  if (best == NULL || best_n < 3 || best_n > 8) return 0;
  int i = best_n, letters = 0, digits = 0;
  while (i > 0 && cw_is_letter(best[i - 1])) i--, letters++;
  while (i > 0 && cw_is_digit(best[i - 1])) i--, digits++;
  if (letters < 1 || letters > 4 || digits < 1 || digits > 2 || i < 1 || i > 3) return 0;
  int letter = 0;
  for (int j = 0; j < i; j++) {
    if (cw_is_letter(best[j])) letter = 1;
    else if (!cw_is_digit(best[j])) return 0;
  }
  return letter;
}

// What a reading earns for looking like CW, a short word less.
static double cw_bonus(const Cw* cw, const char* w) {
  size_t n = strlen(w);
  if (n == 0) return 0;
  double scale = n >= 3 ? 1 : (double)n / 3;
  int known = cw_known(cw, w);
  if (known == 2) return CW_BONUS_HINT * scale;
  if (known == 1) return CW_BONUS_WORD * scale;
  if (cw_is_call(w)) return CW_BONUS_CALL;
  int digits = 1;
  for (const char* c = w; *c; c++) digits = digits && cw_is_digit(*c);
  return digits && n <= 4 ? CW_BONUS_NUMBER * scale : 0;
}

// --- Saying what was read -------------------------------------------------------

// The provisional text: the word read but not yet final, then what was
// read mark by mark since, replacing what was said provisionally before.
static void cw_say_tail(CwStream* st, ModemEmit* emit) {
  if (st->quiet) return;
  char text[CW_HELD_TEXT + CW_TAIL_SAID * 8 + 2];
  size_t at = strlen(st->held_word);
  memcpy(text, st->held_word, at);
  double confidence = 0;
  int sure = 0;
  for (int i = 0; i < st->tail_count; i++) {
    size_t n = strlen(st->tail[i].text);
    memcpy(text + at, st->tail[i].text, n);
    at += n;
    if (!isnan(st->tail[i].confidence)) {
      confidence += st->tail[i].confidence;
      sure++;
    }
  }
  text[at] = '\0';
  const CwSaid* last = st->tail_count > 0 ? &st->tail[st->tail_count - 1] : NULL;
  int64_t frame = st->runs_count > 0 ? st->runs[0].frame : st->tail_count > 0 ? st->tail[0].frame : 0;
  modem_emit_text(emit, st->id, text, 0, frame, last != NULL ? last->snr : NAN, sure > 0 ? confidence / sure : NAN, last != NULL ? last->wpm : NAN,
                  st->voice_said >= 0 ? st->voices[st->voice_said].id : -1);
}

// A character or word space read mark by mark: provisional, said with the
// rest.
static void cw_say(CwStream* st, const char* text, int64_t frame, double confidence, ModemEmit* emit) {
  if (st->tail_count >= CW_TAIL_SAID) {
    st->tail_count--;
    memmove(st->tail, st->tail + 1, sizeof(CwSaid) * (size_t)st->tail_count);
  }
  CwSaid* s = &st->tail[st->tail_count++];
  snprintf(s->text, sizeof s->text, "%s", text);
  s->frame = frame;
  s->snr = cw_snr(st);
  s->confidence = confidence;
  s->wpm = cw_wpm(st);
  cw_say_tail(st, emit);
}

static void cw_record(CwStream* st, int mark, double ms, int64_t frame) {
  if (st->runs_count == CW_TAIL_RUNS) {
    // Too much keying with no word in it: noise, not worth reading.
    st->runs_count = 0;
    st->held_word[0] = '\0';
  }
  if (!mark && st->runs_count == 0) return;  // words begin with a mark
  CwRun r = {mark, (float)ms, frame, NAN, NAN};
  if (mark && st->mark_blocks > 0) {
    r.snr = (float)(st->mark_snr / st->mark_blocks);
    r.hz = (float)(st->mark_hz / st->mark_blocks);
  }
  st->runs[st->runs_count++] = r;
}

// --- Reading words --------------------------------------------------------------

static double cw_sq(double x) { return x * x; }

// A fist's word gap, in dots: seven, or longer in step with its letter gap.
static double cw_word_gap(double letter) { return fmax(7, letter * 7 / 3); }

// Runs [from, to) at a dot of [dot] ms, by a fist whose letters are
// [letter] dots apart: each mark a dot
// or a dash, each space inside a character or between two, whichever its
// length fits better ([choice] 1 for a dash or a character's end), what
// that costs, and how much more the other would ([margin]); and what the
// lengths cost against a word gap of [closing] ms after them (0 for none).
static double cw_classify(const CwStream* st, int from, int to, double dot, double letter, double closing, uint8_t* choice, double* margin) {
  const double k = 1 / (2 * CW_FIT_SPREAD * CW_FIT_SPREAD);
  const double word = cw_word_gap(letter);
  double cost = 0;
  for (int i = from; i < to; i++) {
    const CwRun* r = &st->runs[i];
    double u = r->ms / dot, c1 = cw_sq(log(u)), c3 = cw_sq(log(u / (r->mark ? 3 : letter)));
    if (!r->mark && cw_sq(log(u / word)) < fmin(c1, c3)) cost += CW_FIT_SPLIT;
    choice[i - from] = c3 < c1;
    margin[i - from] = k * fabs(c1 - c3);
    cost += k * fmin(c1, c3);
  }
  if (closing > 0) {
    double u = closing / dot;
    if (u < word) cost += cw_sq(log(u / word)) / (2 * CW_FIT_GAP_SPREAD * CW_FIT_GAP_SPREAD);
  }
  return cost;
}

// Runs [from, to) spelt as [choice] says, into [text]: what its patterns
// that are no character cost, and [one_kind] set when every mark is the
// same.
static double cw_spell(const CwStream* st, int from, int to, const uint8_t* choice, char* text, int* one_kind) {
  char pattern[CW_PATTERN_MAX + 1];
  int len = 0, overflow = 0, dots = 0, dashes = 0;
  size_t at = 0;
  double cost = 0;
  text[0] = '\0';
  for (int i = from; i <= to; i++) {
    int end = i == to;
    if (!end && st->runs[i].mark) {
      if (len < CW_PATTERN_MAX) pattern[len++] = choice[i - from] ? '-' : '.';
      else overflow = 1;
      if (choice[i - from]) dashes++;
      else dots++;
      continue;
    }
    if ((end || choice[i - from]) && len > 0) {
      pattern[len] = '\0';
      const char* c = overflow ? NULL : cw_lookup(pattern);
      if (c == NULL) {
        c = "*";
        cost += CW_FIT_INVALID;
      }
      size_t n = strlen(c);
      if (at + n < CW_WORD_TEXT) {
        memcpy(text + at, c, n + 1);
        at += n;
      }
      len = 0;
      overflow = 0;
    }
  }
  *one_kind = dots == 0 || dashes == 0;
  return cost;
}

typedef struct {
  char text[CW_WORD_TEXT];
  double cost;
} CwAlt;

static void cw_alt(CwAlt* alts, int* count, const char* text, double cost) {
  for (int i = 0; i < *count; i++) {
    if (strcmp(alts[i].text, text) == 0) {
      if (cost < alts[i].cost) alts[i].cost = cost;
      return;
    }
  }
  int at = *count;
  if (at == CW_FIT_ALTS) {
    at = 0;
    for (int i = 1; i < CW_FIT_ALTS; i++) {
      if (alts[i].cost > alts[at].cost) at = i;
    }
    if (alts[at].cost <= cost) return;
  } else {
    (*count)++;
  }
  snprintf(alts[at].text, sizeof alts[at].text, "%s", text);
  alts[at].cost = cost;
}

// The best reading of runs [from, to) as one word, a gap of [closing] ms
// after it: at every speed around each voice's, and every speed there is
// for a voice not heard before, each weighed by its speed and level
// against the voice's.
static void cw_fit_word(const CwStream* st, int from, int to, double closing, CwWord* out) {
  const Cw* cw = st->owner;
  double snr = 0, hz = 0;
  int marks = 0, levels = 0;
  for (int i = from; i < to; i++) {
    if (!st->runs[i].mark) continue;
    marks++;
    if (!isnan(st->runs[i].snr)) {
      snr += st->runs[i].snr;
      hz += st->runs[i].hz;
      levels++;
    }
  }
  if (levels > 0) {
    snr /= levels;
    hz /= levels;
  }
  CwAlt alts[CW_FIT_ALTS];
  int alt_count = 0;
  out->cost = INFINITY;
  out->from = from;
  out->to = to;
  out->marks = marks;
  out->snr = levels > 0 ? snr : NAN;
  out->hz = levels > 0 ? hz : NAN;
  char text[CW_WORD_TEXT];
  uint8_t choice[CW_FIT_WORD_RUNS * 4];
  double margin[CW_FIT_WORD_RUNS * 4];
  if (to - from > CW_FIT_WORD_RUNS * 4) to = from + CW_FIT_WORD_RUNS * 4;
  // Each voice with its own fist; a new one as an even fist or a loose one.
  for (int f = 0; f < st->voice_count + 2; f++) {
    int v = f < st->voice_count ? f : st->voice_count;
    int fresh = v == st->voice_count;
    double centre = 0, spread = 1, extra = CW_FIT_WORD, fast = 0, slow = 0;
    double letter = CW_LETTER_GAP;
    int speeds;
    if (!fresh) {
      const CwVoice* voice = &st->voices[v];
      centre = voice->dot_ms;
      spread = CW_VOICE_SPREAD;
      letter = voice->letter;
      speeds = CW_FIT_SPEEDS;
      if (levels > 0 && !isnan(voice->snr)) extra += cw_sq((snr - voice->snr) / CW_VOICE_SNR_DB) / 2 + cw_sq((hz - voice->hz) / CW_VOICE_HZ) / 2;
    } else {
      if (f > st->voice_count) {
        letter = CW_LETTER_LOOSE;
        extra += CW_LETTER_LOOSE_COST;
      }
      double expected = cw->initial_wpm;
      double low = cw->wpm_low > 0 ? fmin(cw->wpm_low, expected) : expected * CW_RANGE_LOW;
      double high = cw->wpm_high > 0 ? fmax(cw->wpm_high, expected) : expected * CW_RANGE_HIGH;
      fast = log(1200.0 / high);
      slow = log(1200.0 / low);
      speeds = CW_FIT_NEW_SPEEDS;
      if (st->voice_count > 0) extra += CW_NEW_VOICE;
    }
    for (int k = 0; k < speeds; k++) {
      double dot;
      if (fresh) dot = CW_MIN_DOT_MS * exp(log(CW_MAX_DOT_MS / CW_MIN_DOT_MS) * k / (speeds - 1));
      else dot = cw_clamp(centre * exp(log(0.5) + log(4.0) * k / (speeds - 1)), CW_MIN_DOT_MS, CW_MAX_DOT_MS);
      double base = cw_classify(st, from, to, dot, letter, closing, choice, margin) + extra;
      if (fresh) {
        double past = fmax(0, fmax(fast - log(dot), log(dot) - slow));
        base += cw_sq(past) / (2 * CW_RANGE_SPREAD * CW_RANGE_SPREAD);
      } else {
        base += cw_sq(log(dot / centre)) / (2 * spread * spread);
      }
      // The marks and spaces nearest the line between their two kinds are
      // read both ways: a gap run short between two letters, a dash keyed
      // light.
      int doubtful[CW_FIT_DOUBTFUL];
      int doubtful_count = 0;
      for (int i = 0; i < to - from; i++) {
        if (margin[i] >= CW_FIT_AMBIGUOUS) continue;
        if (doubtful_count < CW_FIT_DOUBTFUL) {
          doubtful[doubtful_count++] = i;
          continue;
        }
        int surest = 0;
        for (int d = 1; d < CW_FIT_DOUBTFUL; d++) {
          if (margin[doubtful[d]] > margin[doubtful[surest]]) surest = d;
        }
        if (margin[i] < margin[doubtful[surest]]) doubtful[surest] = i;
      }
      for (int mask = 0; mask < (1 << doubtful_count); mask++) {
        double cost = base;
        for (int b = 0; b < doubtful_count; b++) {
          if (!(mask & (1 << b))) continue;
          choice[doubtful[b]] ^= 1;
          cost += margin[doubtful[b]];
        }
        int one_kind;
        cost += cw_spell(st, from, to, choice, text, &one_kind) - cw_bonus(cw, text);
        for (int b = 0; b < doubtful_count; b++) {
          if (mask & (1 << b)) choice[doubtful[b]] ^= 1;
        }
        cw_alt(alts, &alt_count, text, cost);
        if (cost < out->cost) {
          out->cost = cost;
          out->dot_ms = dot;
          out->voice = fresh ? CW_VOICES : v;
          out->letter = letter;
          out->one_kind = one_kind;
          snprintf(out->text, sizeof out->text, "%s", text);
        }
      }
    }
  }
  double sum = 0;
  for (int i = 0; i < alt_count; i++) sum += exp(-(alts[i].cost - out->cost));
  out->confidence = sum > 0 ? 1 / sum : 0;
  if (out->one_kind) {
    const CwVoice* voice = out->voice < st->voice_count ? &st->voices[out->voice] : NULL;
    int confirmed = voice != NULL && voice->confirmed >= CW_CONFIRMED_MARKS && fabs(log(out->dot_ms / voice->dot_ms)) < 0.2;
    if (!confirmed) out->confidence *= CW_ONE_KIND_DOUBT;
  }
}

// What [word] says of its fist, read again at its speed: the mean of the
// gaps between its letters, in dots; NAN for a word of one letter.
static double cw_letter_gap(const CwStream* st, const CwWord* word) {
  uint8_t choice[CW_FIT_WORD_RUNS * 4];
  double margin[CW_FIT_WORD_RUNS * 4];
  int to = word->to - word->from > CW_FIT_WORD_RUNS * 4 ? word->from + CW_FIT_WORD_RUNS * 4 : word->to;
  cw_classify(st, word->from, to, word->dot_ms, word->letter, 0, choice, margin);
  double gaps = 0;
  int gap_count = 0;
  for (int i = word->from; i < to; i++) {
    if (st->runs[i].mark || !choice[i - word->from]) continue;
    gaps += st->runs[i].ms / word->dot_ms;
    gap_count++;
  }
  return gap_count > 0 ? gaps / gap_count : NAN;
}

// The voice [word] goes to, made if new, and what it teaches it.
static int cw_learn_voice(CwStream* st, CwWord* word) {
  double letter = cw_letter_gap(st, word);
  int v = word->voice;
  if (v >= st->voice_count) {
    // A new voice that keys, sounds and stands like one already heard is it.
    for (int c = 0; c < st->voice_count; c++) {
      const CwVoice* like = &st->voices[c];
      if (fabs(log(word->dot_ms / like->dot_ms)) >= CW_VOICE_LIKE) continue;
      if (!isnan(word->snr) && !isnan(like->snr) && (fabs(word->snr - like->snr) >= CW_VOICE_SNR_DB || fabs(word->hz - like->hz) >= CW_VOICE_HZ)) continue;
      v = c;
      break;
    }
  }
  if (v >= st->voice_count) {
    if (st->voice_count < CW_VOICES) {
      v = st->voice_count++;
    } else {
      v = 0;
      for (int i = 1; i < CW_VOICES; i++) {
        if (st->voices[i].used < st->voices[v].used) v = i;
      }
    }
    CwVoice* voice = &st->voices[v];
    voice->id = st->next_voice++;
    voice->dot_ms = word->dot_ms;
    voice->snr = word->snr;
    voice->hz = word->hz;
    voice->confirmed = word->one_kind ? 0 : word->marks;
    voice->letter = isnan(letter) ? word->letter : cw_clamp(letter, CW_LETTER_GAP, CW_LETTER_FIST_MAX);
  } else {
    CwVoice* voice = &st->voices[v];
    double r = log(word->dot_ms / voice->dot_ms);
    if (word->confidence >= 0.3) {
      voice->dot_ms *= exp(fmin(0.5, word->marks / 16.0) * r);
      if (!word->one_kind) voice->confirmed += word->marks;
      if (!isnan(letter)) voice->letter = cw_clamp(voice->letter + 0.3 * (letter - voice->letter), CW_LETTER_GAP, CW_LETTER_FIST_MAX);
    }
    if (!isnan(word->snr)) {
      if (isnan(voice->snr)) {
        voice->snr = word->snr;
        voice->hz = word->hz;
      } else {
        voice->snr += 0.3 * (word->snr - voice->snr);
        voice->hz += 0.3 * (word->hz - voice->hz);
      }
    }
  }
  if (st->voices[v].confirmed > CW_CONFIRMED_MARKS) st->voices[v].confirmed = CW_CONFIRMED_MARKS;
  st->voices[v].used = st->blocks;
  word->voice = v;
  return v;
}

// The marks and spaces since the last final word read as words, where
// they fall chosen with them; the words made final, all of them when
// [forced], else all but a last one the gap after it ([closing] ms, still
// running) is too short to end at its speed.
static void cw_fit(CwStream* st, double closing, int forced, ModemEmit* emit) {
  if (st->quiet || st->runs_count == 0) return;
  int n = st->runs_count;
  if (!st->runs[n - 1].mark) n--;
  // The longest spaces are where the words may part: never one a dot long
  // at the quickest speed heard.
  double quickest = st->dot_ms;
  for (int v = 0; v < st->voice_count; v++) quickest = fmin(quickest, st->voices[v].dot_ms);
  int bounds[CW_FIT_BOUNDS];
  int bound_count = 0;
  for (int i = 1; i < n; i++) {
    if (st->runs[i].mark || st->runs[i].ms < CW_BOUND_DOTS * quickest) continue;
    int at = bound_count;
    if (bound_count < CW_FIT_BOUNDS) bound_count++;
    else if (st->runs[i].ms <= st->runs[bounds[CW_FIT_BOUNDS - 1]].ms) continue;
    else at = CW_FIT_BOUNDS - 1;
    while (at > 0 && st->runs[bounds[at - 1]].ms < st->runs[i].ms) {
      bounds[at] = bounds[at - 1];
      at--;
    }
    bounds[at] = i;
  }
  for (int i = 1; i < bound_count; i++) {
    for (int j = i; j > 0 && bounds[j - 1] > bounds[j]; j--) {
      int t = bounds[j];
      bounds[j] = bounds[j - 1];
      bounds[j - 1] = t;
    }
  }
  // Node 0 the start, node j the space bounds[j - 1], the last the end.
  int nodes = bound_count + 2;
  double best[CW_FIT_BOUNDS + 2];
  int back[CW_FIT_BOUNDS + 2];
  CwWord words[CW_FIT_BOUNDS + 2];
  best[0] = 0;
  for (int j = 1; j < nodes; j++) {
    best[j] = INFINITY;
    int to = j == nodes - 1 ? n : bounds[j - 1];
    double gap = j == nodes - 1 ? closing : st->runs[to].ms;
    for (int i = j - 1; i >= 0; i--) {
      int from = i == 0 ? 0 : bounds[i - 1] + 1;
      if ((to - from > CW_FIT_WORD_RUNS || j - i > CW_FIT_WORD_BOUNDS) && i < j - 1) break;
      if (isinf(best[i]) || to <= from) continue;
      CwWord w;
      cw_fit_word(st, from, to, gap, &w);
      if (best[i] + w.cost < best[j]) {
        best[j] = best[i] + w.cost;
        back[j] = i;
        words[j] = w;
      }
    }
  }
  CwWord read[CW_FIT_BOUNDS + 2];
  int count = 0;
  for (int j = nodes - 1; j > 0; j = back[j]) {
    if (isinf(best[j])) return;
    read[count++] = words[j];
  }
  for (int a = 0, b = count - 1; a < b; a++, b--) {
    CwWord t = read[a];
    read[a] = read[b];
    read[b] = t;
  }
  // The last words stay provisional until five characters follow them:
  // read at a wrong speed, a long letter gap is a word's end, and only
  // the letters after it show the speed right.
  int keep = 0;
  if (!forced) {
    size_t after = 0;
    while (keep < count && after < CW_HOLD_CHARS) after += strlen(read[count - 1 - keep++].text);
  }
  for (int w = 0; w < count - keep; w++) {
    CwWord* word = &read[w];
    int v = cw_learn_voice(st, word);
    st->voice_said = v;
    // The word's own level over the floor: made final at a pause, the
    // stream's has fallen with the silence.
    double snr = isnan(word->snr) || !st->levels_ready ? cw_snr(st) : word->snr - st->noise_db;
    double level = cw_clamp((snr - CW_MIN_SNR_DB) / 12, 0, 1);
    double confidence = word->confidence * (0.6 + 0.4 * level);
    int id = st->voices[v].id;
    modem_emit_text(emit, st->id, word->text, 1, st->runs[word->from].frame, snr, confidence, 1200.0 / word->dot_ms, id);
    int64_t after = word->to < st->runs_count ? st->runs[word->to].frame : st->runs[word->to - 1].frame + (int64_t)(st->runs[word->to - 1].ms * CW_RATE / 1000);
    modem_emit_text(emit, st->id, " ", 1, after, snr, NAN, 1200.0 / word->dot_ms, id);
  }
  if (keep) {
    int from = read[count - keep].from;
    st->runs_count -= from;
    memmove(st->runs, st->runs + from, sizeof(CwRun) * (size_t)st->runs_count);
    size_t at = 0;
    for (int w = count - keep; w < count; w++) {
      // Each held word ended at a gap, the last one too: what is read
      // after it is the next word's.
      at += (size_t)snprintf(st->held_word + at, sizeof st->held_word - at, "%s ", read[w].text);
      if (at >= sizeof st->held_word) {
        at = sizeof st->held_word - 1;
        break;
      }
    }
    // Read once in each gap: again only at a pause, or after the next mark.
    st->fit_after_ms = INFINITY;
  } else {
    st->runs_count = 0;
    st->held_word[0] = '\0';
  }
  st->tail_count = 0;
  cw_say_tail(st, emit);
}

static void cw_report(CwStream* st, ModemEmit* emit) {
  if (st->quiet && !st->announced) return;
  st->announced = 1;
  int locked = st->state == MODEM_STREAM_LOCKED;
  modem_emit_stream(emit, st->id, st->state, st->hz, st->width, locked ? cw_snr(st) : NAN, locked ? cw_wpm(st) : NAN);
  st->last_report_block = st->blocks;
}

static void cw_tune(CwStream* st, double hz) {
  st->hz = cw_clamp(hz, 100.0, CW_RATE * 0.45);
  st->step = 2 * CW_PI * st->hz / CW_RATE;
}

static void cw_set_width(CwStream* st, double width) {
  st->width = width;
  // A low-pass at the half width, on the baseband either side of the pitch.
  modem_lowpass(&st->filter, CW_FILTER_STAGES, st->width / 2, CW_RATE);
}

static void cw_open(Cw* cw, CwStream* st, int64_t id, double hz, double width, int found) {
  memset(st, 0, sizeof *st);
  st->first_tick = cw->ticks;
  int slot = (int)(st - cw->streams);
  for (int j = 0; j < CW_MAX_STREAMS; j++) {
    memset(&cw->pairs[slot][j], 0, sizeof(CwPair));
    memset(&cw->pairs[j][slot], 0, sizeof(CwPair));
  }
  st->used = 1;
  st->id = id;
  st->found = found;
  cw_set_width(st, width > 0 ? cw_clamp(width, 20.0, 1000.0) : CW_DEFAULT_WIDTH_HZ);
  cw_tune(st, hz);
  st->dot_ms = 1200.0 / cw->initial_wpm;
  st->state = MODEM_STREAM_ACQUIRING;
  st->owner = cw;
  st->voice_said = -1;
}

static void cw_close(CwStream* st, ModemEmit* emit) {
  cw_fit(st, CW_PAUSE_MS, 1, emit);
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
  cw->min_snr_db = CW_MIN_SNR_DB;
  cw_hint(cw, "");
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
  if (strcmp(key, "wpm_low") == 0 || strcmp(key, "wpm_high") == 0) {
    if (cw != NULL) *(key[4] == 'l' ? &cw->wpm_low : &cw->wpm_high) = value > 0 ? cw_clamp(value, 5, 60) : 0;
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
  if (strcmp(key, "shift") == 0) {
    if (cw != NULL) cw->shift_hz += value;
    return 0;
  }
  // The least SNR a stream keys at; 0, the kind's own.
  if (strcmp(key, "min_snr") == 0) {
    if (cw != NULL) cw->min_snr_db = value > 0 ? cw_clamp(value, 3, 40) : CW_MIN_SNR_DB;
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
    cw_say(st, text, st->char_frame, timing * (0.6 + 0.4 * level) * (st->split ? 1 : CW_ONE_KIND_DOUBT), emit);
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
    cw_say(st, " ", frame, NAN, emit);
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

// The dot length [learnt] from the last marks, [marks] of them heard since
// the speed was forgotten, weighed against the expected speed: in log
// units, the marks' reading weighs by their number over a mark's spread,
// far wider while they are all one kind ([split] 0), and the expectation by
// its own, the range's width on the side the reading falls.
static double cw_weigh_dot(const Cw* cw, const CwStream* st, double learnt, int marks, int split) {
  // The station last heard on the stream, once a word has been read from
  // it, else the speed expected.
  int voice = st->voice_said >= 0;
  double expected = voice ? 1200.0 / st->voices[st->voice_said].dot_ms : cw->initial_wpm;
  double low = !voice && cw->wpm_low > 0 ? fmin(cw->wpm_low, expected) : expected * CW_RANGE_LOW;
  double high = !voice && cw->wpm_high > 0 ? fmax(cw->wpm_high, expected) : expected * CW_RANGE_HIGH;
  double reading = log(learnt), centre = log(1200.0 / expected);
  double spread = fmax(0.05, reading < centre ? log(high / expected) : log(expected / low));
  double mark_spread = split ? CW_MARK_SPREAD : CW_ONE_KIND_SPREAD;
  double heard = marks / (mark_spread * mark_spread), prior = 1 / (spread * spread);
  return exp((heard * reading + prior * centre) / (heard + prior));
}

static void cw_end_mark(Cw* cw, CwStream* st, double ms, int64_t frame, ModemEmit* emit) {
  st->last_mark_block = st->blocks;
  st->fit_after_ms = 0;
  // Longer than a dash at the slowest speed read, or, once the speed is
  // known, than a slow dash at it: a carrier or a tune, not Morse. Learnt
  // as a mark, a tune before a station's first call would set its speed
  // to the slowest there is.
  int too_long = ms > 6 * st->dot_ms && st->mark_count >= 4;
  if (too_long && ms <= 3 * CW_MAX_DOT_MS && st->long_marks > 0 && st->marks_since_long <= CW_MARKS) {
    // A second within a few characters: the speed is wrong, and is learnt
    // again from here.
    st->mark_count = 0;
    st->mark_at = 0;
    st->marks_heard = 0;
    st->long_marks = 0;
    too_long = 0;
  }
  if (ms > 3 * CW_MAX_DOT_MS || too_long) {
    st->pattern_len = 0;
    st->pattern_error = 0;
    st->held_count = 0;
    if (too_long) {
      // Kept to be read again: at the speed a second one teaches, it is a
      // dash.
      st->long_marks = 1;
      st->marks_since_long = 0;
      cw_record(st, 1, ms, frame);
    } else {
      cw_fit(st, CW_PAUSE_MS, 1, emit);
      st->runs_count = 0;
    }
    return;
  }
  st->marks_since_long++;
  cw_record(st, 1, ms, frame);
  st->marks[st->mark_at] = ms;
  st->mark_at = (st->mark_at + 1) % CW_MARKS;
  if (st->mark_count < CW_MARKS) st->mark_count++;
  int split = 0;
  if (st->marks_heard < CW_MARKS_WEIGHED) st->marks_heard++;
  double learnt = cw_learn_dot(st, &split);
  split = split && st->mark_count >= CW_SPLIT_MARKS;
  st->split = split;
  st->dot_ms = cw_clamp(cw_weigh_dot(cw, st, learnt, st->marks_heard, split), CW_MIN_DOT_MS, CW_MAX_DOT_MS);
  if (st->sure) {
    cw_add_element(st, ms, frame);
    return;
  }
  cw_hold(st, 1, ms, frame);
  if (!st->quiet && (split || st->held_count >= CW_HELD)) {
    st->sure = split;
    cw_replay(st, emit);
  }
}

// The speed learnt so far: the next keying may be another station's.
static void cw_forget(Cw* cw, CwStream* st) {
  st->sure = 0;
  st->mark_count = 0;
  st->marks_heard = 0;
  st->long_marks = 0;
  st->mark_at = 0;
  st->dot_ms = 1200.0 / cw->initial_wpm;
}

static int cw_compare_double(const void* a, const void* b);

// One 4 ms reading, [p] its power in dB, ending at [frame].
static void cw_block(Cw* cw, CwStream* st, double p, int64_t frame, ModemEmit* emit) {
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
  // A neighbour's station, heard under it, is neither: the levels hold,
  // but for a floor that was set too high.
  if (!st->drowned || settling) st->noise_median_db += p > st->noise_median_db ? step : -step;
  else if (p < st->noise_median_db) st->noise_median_db -= step;
  // A stream opened on a station already keying, more mark than space as
  // a call is, settles its median on the marks, and reads nothing until a
  // long pause brings it down: its spaces, the settle's lowest fifth, are
  // the floor. Noise's lowest fifth is some 5 dB under its median, and a
  // carrier's is the carrier.
  if (settling) st->settle_db[st->blocks - 1] = p;
  if (st->blocks == CW_SETTLE_BLOCKS) {
    double sorted[CW_SETTLE_BLOCKS];
    memcpy(sorted, st->settle_db, sizeof sorted);
    qsort(sorted, CW_SETTLE_BLOCKS, sizeof(double), cw_compare_double);
    double low = sorted[CW_SETTLE_BLOCKS / 5];
    if (sorted[CW_SETTLE_BLOCKS / 2] - low > CW_SETTLE_KEYED_DB) st->noise_median_db = low;
  }
  st->noise_db = st->noise_median_db + 1.6;
  // The peak follows only what stands clear of the floor. Left to sink
  // after its station has gone, it would pass within a few dB of the floor
  // for seconds, and key the noise's own peaks there.
  if (p > st->noise_db + cw->min_snr_db && !st->drowned) st->clear_block = st->blocks;
  else if (st->blocks - st->clear_block > CW_PEAK_HOLD_BLOCKS && st->signal_db > st->noise_db) st->signal_db = st->noise_db;
  if (!st->drowned || settling) {
    if (p > st->signal_db && p > st->noise_db + cw->min_snr_db) st->signal_db += 0.3 * (p - st->signal_db);
    else if (st->key && p > st->noise_db + cw->min_snr_db) st->signal_db += 0.05 * (p - st->signal_db);
    else st->signal_db += 0.002 * (st->noise_db - st->signal_db);
  }
  // Half the peak's amplitude, where the filter's rise and fall are timed
  // alike; on a weak signal, halfway to the floor.
  double snr = st->signal_db - st->noise_db;
  double middle = st->signal_db - (snr / 2 < 6 ? snr / 2 : 6);
  double hysteresis = cw_clamp(snr * 0.1, 0, 1);
  int raw = !settling && !st->drowned && snr >= cw->min_snr_db && (st->key ? p > middle - hysteresis : p > middle + hysteresis);

  int settle = (int)(0.25 * st->dot_ms / CW_BLOCK_MS);
  if (settle < 1) settle = 1;
  st->run++;
  if (raw != st->key) {
    if (++st->raw_run >= settle) {
      double ended_ms = (st->run - st->raw_run) * CW_BLOCK_MS;
      int64_t began = frame - (int64_t)st->run * CW_BLOCK;
      if (st->key) {
        cw_end_mark(cw, st, ended_ms, began, emit);
      } else {
        cw_record(st, 0, ended_ms, began);
        st->mark_snr = 0;
        st->mark_hz = 0;
        st->mark_blocks = 0;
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

  if (!st->key && !st->sure && !st->quiet && st->held_count > 0 && (st->run - st->raw_run) * CW_BLOCK_MS >= 5 * st->dot_ms) {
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
      cw_say(st, " ", frame, NAN, emit);
      st->word_done = 1;
      st->words_text = 0;
    }
  }
  if (st->key) {
    st->mark_snr += p;
    st->mark_hz += st->block_hz;
    st->mark_blocks++;
  } else if (st->runs_count > 0 && !st->quiet) {
    // A word gap at the speed read mark by mark: the words are read, once
    // in the gap, and all of them made final at a pause.
    double space_ms = (st->run - st->raw_run) * CW_BLOCK_MS;
    double due = st->fit_after_ms > 0 ? st->fit_after_ms : 5 * st->dot_ms;
    if (space_ms >= CW_PAUSE_MS) cw_fit(st, space_ms, 1, emit);
    else if (space_ms >= due) cw_fit(st, space_ms, 0, emit);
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
    double sum = 0;
    for (int w = 0; w < CW_SEARCH_WINDOWS; w++) {
      sum += modem_goertzel(cw->window, CW_SEARCH_WINDOWS * CW_SEARCH_WINDOW, cw->window_at + w * CW_SEARCH_WINDOW, cw->hann, CW_SEARCH_WINDOW, hz,
                            CW_RATE);
    }
    power[b] = sum / CW_SEARCH_WINDOWS;
  }
}

static int cw_compare_double(const void* a, const void* b) {
  double x = *(const double*)a, y = *(const double*)b;
  return x < y ? -1 : x > y ? 1 : 0;
}

// Whether [hz] is a peak a stream merged into another stood on: that
// station's, which a stream opened there would read again.
static int cw_absorbed(Cw* cw, double hz) {
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used) continue;
    for (int a = 0; a < CW_ABSORBED; a++) {
      if (st->absorbed_tick[a] == 0) continue;
      if (cw->ticks - st->absorbed_tick[a] > CW_ABSORBED_BLOCKS) {
        st->absorbed_tick[a] = 0;
      } else if (fabs(st->hz + st->absorbed_hz[a] - hz) < CW_SEARCH_STEP_HZ) {
        st->absorbed_tick[a] = cw->ticks;
        return 1;
      }
    }
  }
  return 0;
}

static void cw_absorb(Cw* cw, CwStream* into, const CwStream* from) {
  int at = 0;
  for (int a = 1; a < CW_ABSORBED; a++) {
    if (into->absorbed_tick[a] < into->absorbed_tick[at]) at = a;
  }
  into->absorbed_hz[at] = from->hz - into->hz;
  into->absorbed_tick[at] = cw->ticks;
}

// How far two streams key in step: of the blocks the one keying less
// keyed, those both did. A stream off a station's peak hears it weaker and
// misses some of it, but keys nothing the other does not. Negative until
// each has keyed enough, Morse, to be compared.
static double cw_in_step(const CwPair* p, const CwStream* a, const CwStream* b) {
  if (p->on_a < CW_SYNC_ON || p->on_b < CW_SYNC_ON || a->mark_count < CW_SYNC_MARKS || b->mark_count < CW_SYNC_MARKS) return -1;
  return p->both / fmin(p->on_a, p->on_b);
}

// A stream found beside another, heard keying apart from it: said, and
// what it held read.
static void cw_promote(CwStream* st, ModemEmit* emit) {
  st->quiet = 0;
  cw_report(st, emit);
  int split = 0;
  if (st->mark_count > 0) cw_learn_dot(st, &split);
  if (split || st->held_count >= CW_HELD) {
    st->sure = split;
    cw_replay(st, emit);
  }
}

// One block's keying on every stream, compared pair by pair.
static void cw_compare(Cw* cw, ModemEmit* emit);

// Every stream's block, ending at [frame]: the streams read their blocks
// together, [CW_DROWN_AHEAD] behind, so each is read beside what its
// neighbours heard about then.
static void cw_tick(Cw* cw, int64_t frame, ModemEmit* emit) {
  int64_t now = cw->ticks, read = now - CW_DROWN_AHEAD;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used) continue;
    // Digital silence reads as a floor far under any receiver's noise.
    st->ring_db[now % CW_RING] = 10 * log10(st->block_power / (st->block_at > 0 ? st->block_at : 1) + 1e-10);
    st->hz_ring[now % CW_RING] = atan2(st->rot_im, st->rot_re) * CW_RATE / (2 * CW_PI);
    st->rot_re = st->rot_im = 0;
    st->block_at = 0;
    st->block_power = 0;
  }
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used || read < st->first_tick) continue;
    st->block_db = st->ring_db[read % CW_RING];
    st->block_hz = st->hz_ring[read % CW_RING];
    st->drowned = 0;
    if (!st->levels_ready || st->block_db < st->noise_db + cw->min_snr_db) continue;
    for (int j = 0; j < CW_MAX_STREAMS && !st->drowned; j++) {
      CwStream* o = &cw->streams[j];
      if (j == i || !o->used || fabs(o->hz - st->hz) >= CW_SYNC_NEAR_HZ) continue;
      for (int64_t t = read - CW_DROWN_HANG; t <= now && !st->drowned; t++) {
        if (t >= o->first_tick) st->drowned = o->ring_db[t % CW_RING] - st->block_db >= CW_DROWN_DB;
      }
    }
  }
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (st->used && read >= st->first_tick) cw_block(cw, st, st->block_db, frame - (int64_t)CW_DROWN_AHEAD * CW_BLOCK, emit);
  }
  cw_compare(cw, emit);
}

// Whether [o]'s level jumped as a key's edge does about tick [at], its
// own decoder's.
// Whether [o]'s keying has an edge near tick [at], [last] the latest tick
// its ring holds.
static int cw_edge_near(const CwStream* o, int64_t at, int64_t last) {
  for (int64_t t = at - CW_CLICK_BLOCKS; t <= at + CW_CLICK_BLOCKS && t <= last; t++) {
    if (t - 2 < o->first_tick) continue;
    if (fabs(o->ring_db[t % CW_RING] - o->ring_db[(t - 2) % CW_RING]) >= CW_CLICK_EDGE_DB) return 1;
  }
  return 0;
}

// A mark that starts where a much louder stream's keying has an edge,
// and ends as fast as a 37 wpm dot, is that station's click. A found
// stream that hears clicks in a row hears that station, not one of its
// own: closed.
static void cw_clicks(Cw* cw, ModemEmit* emit) {
  int64_t read = cw->ticks - CW_DROWN_AHEAD;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used || read < st->first_tick) continue;
    int starts = st->key && !st->click_was_key, ends = !st->key && st->click_was_key;
    st->click_was_key = st->key;
    if (starts) st->click_from = read;
    if (!(starts || ends) || !st->levels_ready) continue;
    int found = st->found || cw->skimmed;
    int louder = 0, edge = 0;
    for (int j = 0; j < CW_MAX_STREAMS + cw->beside_count; j++) {
      const CwStream* o = j < CW_MAX_STREAMS ? &cw->streams[j] : cw->beside[j - CW_MAX_STREAMS];
      int64_t offset = j < CW_MAX_STREAMS ? 0 : cw->beside_offset[j - CW_MAX_STREAMS];
      if (j == i || !o->used || !o->levels_ready || o->signal_db - st->signal_db < CW_CLICK_DB) continue;
      louder = 1;
      // Its own decoder's streams hold this tick; another's, beside it,
      // has moved on past its last.
      edge = edge || cw_edge_near(o, st->click_from + offset, o->owner == cw ? cw->ticks : o->owner->ticks - 1);
    }
    st->click_louder = louder;
    if (!louder) {
      st->click_run = 0;
      continue;
    }
    if (starts) {
      // Found beside a much louder station and nothing yet read: held
      // until its marks show whether they are that one's clicks. Words it
      // holds back to read with what follows are already said, and held,
      // would go unsaid.
      if (found && st->voice_count == 0 && st->tail_count == 0 && st->held_word[0] == '\0') st->quiet = 1;
      continue;
    }
    int click = edge && read - st->click_from <= CW_CLICK_SHORT;
    st->click_marks = st->click_marks * CW_CLICK_KEEP + 1;
    st->click_hits = st->click_hits * CW_CLICK_KEEP + click;
    st->click_run = click ? st->click_run + 1 : 0;
    // Closed, and not absorbed as a sideband is: the search may open a
    // stream here again, held until it shows a station of its own. One
    // already judged a station's own says what it read up to its last
    // mark longer than a click, that station's last words: the clicks
    // keep them from ending at a pause, and some came before the louder
    // stream could judge them. One held says nothing, the clicks before
    // these among what it holds.
    if (found && st->click_run >= CW_CLICK_RUN && !st->quiet) {
      while (st->runs_count > 0 && (!st->runs[st->runs_count - 1].mark || st->runs[st->runs_count - 1].ms <= CW_CLICK_SHORT * CW_BLOCK_MS)) st->runs_count--;
      if (st->runs_count == 0) {
        // Its last words already final: what it says still pending is clicks.
        st->tail_count = 0;
        st->held_word[0] = '\0';
        cw_say_tail(st, emit);
      }
      cw_close(st, emit);
    } else if (found && st->click_run >= CW_CLICK_RUN) {
      st->runs_count = 0;
      st->tail_count = 0;
      st->held_word[0] = '\0';
      cw_say_tail(st, emit);
      st->state = MODEM_STREAM_LOST;
      cw_report(st, emit);
      st->used = 0;
    }
  }
}

static void cw_compare(Cw* cw, ModemEmit* emit) {
  cw_clicks(cw, emit);
  cw->ticks++;
  const double keep = 1 - 1 / CW_SYNC_BLOCKS;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* a = &cw->streams[i];
    if (!a->used) continue;
    for (int j = i + 1; j < CW_MAX_STREAMS; j++) {
      CwStream* b = &cw->streams[j];
      // A stream keys nothing while its floor settles: compared from when
      // both can.
      if (!b->used || a->blocks <= CW_SETTLE_BLOCKS || b->blocks <= CW_SETTLE_BLOCKS) continue;
      CwPair* p = &cw->pairs[i][j];
      p->on_a = p->on_a * keep + (a->key ? 1 : 0);
      p->on_b = p->on_b * keep + (b->key ? 1 : 0);
      p->both = p->both * keep + (a->key && b->key ? 1 : 0);
      p->louder = p->louder * keep + (a->key && b->key ? a->block_db - b->block_db : 0);
    }
  }
  // One station on two streams: the one on its stronger peak keeps it,
  // and a tracked one always does.
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    for (int j = i + 1; j < CW_MAX_STREAMS && cw->streams[i].used; j++) {
      CwStream* a = &cw->streams[i];
      CwStream* b = &cw->streams[j];
      if (!b->used || fabs(a->hz - b->hz) >= CW_SYNC_NEAR_HZ) continue;
      if (cw_in_step(&cw->pairs[i][j], a, b) < CW_SYNC_SAME) continue;
      if (!a->found && !b->found) continue;
      CwStream* lose;
      if (!a->found || !b->found) lose = a->found ? a : b;
      else lose = cw->pairs[i][j].louder >= 0 ? b : a;
      cw_absorb(cw, lose == a ? b : a, lose);
      cw_close(lose, emit);
    }
  }
  // A quiet stream is said once it keys apart from every stream near it,
  // or has held all it can.
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* q = &cw->streams[i];
    if (!q->used || !q->quiet) continue;
    int apart = 1;
    for (int j = 0; j < CW_MAX_STREAMS && apart; j++) {
      CwStream* o = &cw->streams[j];
      if (j == i || !o->used || fabs(q->hz - o->hz) >= CW_SYNC_NEAR_HZ) continue;
      const CwPair* p = i < j ? &cw->pairs[i][j] : &cw->pairs[j][i];
      double on_q = i < j ? p->on_a : p->on_b, on_o = i < j ? p->on_b : p->on_a;
      if (on_q < CW_SYNC_ON || q->mark_count < CW_SYNC_MARKS) apart = 0;
      else apart = on_o < CW_SYNC_ON / 2 || p->both / fmin(on_q, on_o) <= CW_SYNC_APART;
    }
    // Beside a much louder stream, its marks judged first: let out on its
    // first, a click is said.
    int own = q->click_marks >= CW_CLICK_MARKS ? q->click_hits <= CW_CLICK_APART * q->click_marks : !q->click_louder;
    if ((apart || q->held_count >= CW_HELD) && own) cw_promote(q, emit);
  }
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
    if (cw_absorbed(cw, peak_hz[p])) continue;
    cw_open(cw, free_slot, modem_new_stream_id(emit), peak_hz[p], CW_DEFAULT_WIDTH_HZ, 1);
    free_slot->last_mark_block = 0;
    for (int i = 0; i < CW_MAX_STREAMS; i++) {
      CwStream* other = &cw->streams[i];
      if (other != free_slot && other->used && fabs(other->hz - free_slot->hz) < CW_SYNC_NEAR_HZ) free_slot->quiet = 1;
    }
    cw_report(free_slot, emit);
  }

  // A found stream beside another narrows to keep that one out of it, as
  // far as its station's own keying allows.
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used || !st->found) continue;
    double nearest = INFINITY;
    for (int j = 0; j < CW_MAX_STREAMS; j++) {
      if (j != i && cw->streams[j].used) nearest = fmin(nearest, fabs(cw->streams[j].hz - st->hz));
    }
    double width = cw_clamp(CW_NEIGHBOUR_WIDTH * nearest, CW_MIN_FOUND_WIDTH_HZ, CW_DEFAULT_WIDTH_HZ);
    if (fabs(width - st->width) < CW_WIDTH_STEP_HZ) continue;
    cw_set_width(st, width);
    cw_report(st, emit);
  }
}

static void cw_process(void* self, const float* x, int n, int64_t first, ModemEmit* emit) {
  Cw* cw = (Cw*)self;
  if (cw->shift_hz != 0) {
    for (int i = 0; i < CW_MAX_STREAMS; i++) {
      CwStream* st = &cw->streams[i];
      if (!st->used || !st->found) continue;
      double hz = st->hz + cw->shift_hz;
      if (hz < CW_SEARCH_LOW_HZ || hz > CW_SEARCH_HIGH_HZ) {
        // Lost at the pitch it moved to: out of range, as a reader can tell.
        st->hz = hz;
        cw_close(st, emit);
        continue;
      }
      cw_tune(st, hz);
      cw_report(st, emit);
    }
    cw->shift_hz = 0;
    // What the window holds was heard before the move, at the old pitches.
    if (cw->found_max > 0) cw_search_restart(cw);
  }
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
      in_i = modem_lowpass_run(&st->filter, st->zi, in_i);
      in_q = modem_lowpass_run(&st->filter, st->zq, in_q);
      // How far the baseband turned since the last sample: a tone's
      // distance from the stream's pitch.
      st->rot_re += in_i * st->last_i + in_q * st->last_q;
      st->rot_im += in_q * st->last_i - in_i * st->last_q;
      st->last_i = in_i;
      st->last_q = in_q;
      // Twice the baseband's mean square: a tone's own mean square.
      st->block_power += 2 * (in_i * in_i + in_q * in_q);
      st->block_at++;
    }
    if (++cw->tick_at == CW_BLOCK) {
      cw->tick_at = 0;
      cw_tick(cw, first + k + 1, emit);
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
  cw->tick_at = 0;
  for (int i = 0; i < CW_MAX_STREAMS; i++) {
    CwStream* st = &cw->streams[i];
    if (!st->used) continue;
    memset(st->zi, 0, sizeof st->zi);
    memset(st->zq, 0, sizeof st->zq);
    st->block_at = 0;
    st->block_power = 0;
    st->drowned = 0;
    st->first_tick = cw->ticks;
    st->key = 0;
    st->run = 0;
    st->raw_run = 0;
    st->held_count = 0;
    st->pattern_len = 0;
    st->pattern_error = 0;
    st->char_done = 1;
    st->word_done = 1;
    if (st->words_text) {
      cw_say(st, " ", first, NAN, emit);
      st->words_text = 0;
    }
    st->rot_re = st->rot_im = 0;
    cw_fit(st, CW_PAUSE_MS, 1, emit);
  }
  cw_search_restart(cw);
}

static const ModemKind g_modem_cw = {
    "cw", CW_RATE, cw_create, cw_destroy, cw_set, cw_track, cw_untrack, cw_process, cw_gap, cw_hint,
};
