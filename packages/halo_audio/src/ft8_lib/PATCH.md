# ft8_lib, as vendored

Karlis Goba's FT8/FT4 library (MIT, `LICENSE`), at the commit in `VERSION`,
with its KISS FFT (Mark Borgerding, BSD-3-Clause, the notice in each
`fft/` file). Only what decoding and encoding need: `ft8/`, `fft/`, and
`common/monitor.*` with `common/common.h`. Its `ft4_ft8_public/` is
WSJT-X's own code, GPL, and is not here; nor are its demos.

`halo_modem_ftx.c` compiles these into halo_audio's one translation unit.
What changes, and why:

- `common/monitor.c`, `common/monitor.h`: includes name their files
  relative to themselves, not to the library's root, which no build here
  puts on the include path.
- `common/monitor.c`, `common/monitor.h`: the analysis frame and its
  spectrum live on `monitor_t`, allocated with it, instead of in arrays
  sized at run time: MSVC's C compiler has no variable-length arrays.
- `ft8/decode.c`: `ft8_decode_multi_symbols`'s scratch is sized to its
  bound (three symbols, 512 tones), for the same reason.
- `ft8/message.c`: `unpackgrid` writes its "R " with `strcpy`: MSVC's C
  library has no `stpcpy`.
- `fft/_kiss_fft_guts.h`: an include guard. In one translation unit
  `kiss_fft.c` and `kiss_fftr.c` both include it.
- `common/monitor.c`: the window is filled only when its allocation
  succeeded; the caller checks every buffer `monitor_init` allocates and
  refuses a monitor missing one.
