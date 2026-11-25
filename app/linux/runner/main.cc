#include "my_application.h"
#include "renderer_fallback.h"

int main(int argc, char** argv) {
  // Created first: it sets the program name GTK reads when the probe below
  // opens the display.
  g_autoptr(MyApplication) app = my_application_new();
  renderer_fallback_apply(argv);
  return g_application_run(G_APPLICATION(app), argc, argv);
}
