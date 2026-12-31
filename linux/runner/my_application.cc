#include "my_application.h"

#include <flutter_linux/flutter_linux.h>

#include "flutter/generated_plugin_registrant.h"

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

// Wide enough for the sidebar and two columns.
static constexpr int kDefaultWidth = 1280;
static constexpr int kDefaultHeight = 800;
// The smallest phone the interface is made for.
static constexpr int kMinimumWidth = 360;
static constexpr int kMinimumHeight = 480;

// The file that keeps the size of the window until the next launch.
static gchar* window_state_path() {
  return g_build_filename(g_get_user_state_dir(), APPLICATION_ID, "window.ini",
                          nullptr);
}

static void restore_window_size(GtkWindow* window) {
  g_autofree gchar* path = window_state_path();
  g_autoptr(GKeyFile) state = g_key_file_new();
  g_key_file_load_from_file(state, path, G_KEY_FILE_NONE, nullptr);
  // Whatever is missing or damaged reads as zero.
  int width = g_key_file_get_integer(state, "window", "width", nullptr);
  int height = g_key_file_get_integer(state, "window", "height", nullptr);
  gtk_window_set_default_size(window, width > 0 ? width : kDefaultWidth,
                              height > 0 ? height : kDefaultHeight);
  if (g_key_file_get_boolean(state, "window", "maximized", nullptr)) {
    gtk_window_maximize(window);
  }
}

static void save_window_size(GtkWindow* window) {
  g_autofree gchar* path = window_state_path();
  g_autoptr(GKeyFile) state = g_key_file_new();
  g_key_file_load_from_file(state, path, G_KEY_FILE_NONE, nullptr);
  gboolean is_maximized = gtk_window_is_maximized(window);
  g_key_file_set_boolean(state, "window", "maximized", is_maximized);
  // A maximized window goes back to the size it had before.
  if (!is_maximized) {
    int width, height;
    gtk_window_get_size(window, &width, &height);
    g_key_file_set_integer(state, "window", "width", width);
    g_key_file_set_integer(state, "window", "height", height);
  }
  g_autofree gchar* directory = g_path_get_dirname(path);
  g_mkdir_with_parents(directory, 0700);
  g_autoptr(GError) error = nullptr;
  if (!g_key_file_save_to_file(state, path, &error)) {
    g_warning("Failed to save the window size: %s", error->message);
  }
}

// Desktops that find no .desktop file for the app show this icon.
static void set_window_icon(GtkWindow* window) {
  g_autofree gchar* executable = g_file_read_link("/proc/self/exe", nullptr);
  if (executable == nullptr) return;
  g_autofree gchar* directory = g_path_get_dirname(executable);
  g_autofree gchar* icon =
      g_build_filename(directory, "data", "app_icon.png", nullptr);
  gtk_window_set_icon_from_file(window, icon, nullptr);
}

// Called when first Flutter frame received.
static void first_frame_cb(MyApplication* self, FlView* view) {
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}

// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);

  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
  gtk_window_set_title(window, "Tempo");
  set_window_icon(window);
  restore_window_size(window);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  // While the window grows, its own background shows for a moment. It is as
  // light or dark as the desktop.
  GdkRGBA background_color = {0, 0, 0, 0};
  fl_view_set_background_color(view, &background_color);
  gtk_widget_set_size_request(GTK_WIDGET(view), kMinimumWidth, kMinimumHeight);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  // Show the window when Flutter renders.
  // Requires the view to be realized so we can start rendering.
  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return TRUE;
}

// Implements GtkApplication::window_removed.
//
// Flutter takes the window out of the application right before it quits.
static void my_application_window_removed(GtkApplication* application,
                                          GtkWindow* window) {
  save_window_size(window);

  GTK_APPLICATION_CLASS(my_application_parent_class)
      ->window_removed(application, window);
}

// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  GTK_APPLICATION_CLASS(klass)->window_removed = my_application_window_removed;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  // Set the program name to the application ID, which helps various systems
  // like GTK and desktop environments map this running application to its
  // corresponding .desktop file. This ensures better integration by allowing
  // the application to be recognized beyond its binary name.
  g_set_prgname(APPLICATION_ID);

  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                     "application-id", APPLICATION_ID, "flags",
                                     G_APPLICATION_NON_UNIQUE, nullptr));
}
