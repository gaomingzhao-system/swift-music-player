#include "my_application.h"

#include <unistd.h>

int main(int argc, char** argv) {
  g_autoptr(MyApplication) app = my_application_new();
  int status = g_application_run(G_APPLICATION(app), argc, argv);
  // Flutter still draws on a thread of its own. A normal exit cleans up the
  // graphics driver under its feet, which crashes the app now and then.
  _exit(status);
}
