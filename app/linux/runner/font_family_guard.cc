#include <dlfcn.h>
#include <fontconfig/fontconfig.h>
#include <glib.h>

// Flutter's font manager never returns when fontconfig lists a font without a
// family name: the engine spins before Dart starts and the window is never
// shown. docs/quirks.md says where such fonts come from and when this file can
// go.
//
// The engine gets its font list from FcInitLoadConfigAndFonts, and a symbol the
// executable defines is found before a library's. Nothing in the runner calls
// this: the engine does, and gets fontconfig's own answer without those fonts.
// Stopping the loop alone would not be enough. fontconfig scores a missing
// property as a perfect match, so a font without a family also wins the
// fallback for characters it cannot draw.

static void drop_fonts_without_family(FcFontSet* fonts) {
  if (fonts == nullptr) {
    return;
  }
  int kept = 0;
  for (int i = 0; i < fonts->nfont; i++) {
    FcPattern* font = fonts->fonts[i];
    FcChar8* text = nullptr;
    if (FcPatternGetString(font, FC_FAMILY, 0, &text) != FcResultNoMatch) {
      fonts->fonts[kept++] = font;
      continue;
    }
    if (FcPatternGetString(font, FC_FILE, 0, &text) == FcResultMatch) {
      g_message("Ignoring a font without a family name: %s", text);
    }
    FcPatternDestroy(font);
  }
  fonts->nfont = kept;
}

extern "C" FcConfig* FcInitLoadConfigAndFonts() {
  static auto load = reinterpret_cast<FcConfig* (*)()>(
      dlsym(RTLD_NEXT, "FcInitLoadConfigAndFonts"));
  FcConfig* config = load();
  if (config != nullptr) {
    drop_fonts_without_family(FcConfigGetFonts(config, FcSetSystem));
    drop_fonts_without_family(FcConfigGetFonts(config, FcSetApplication));
  }
  return config;
}
