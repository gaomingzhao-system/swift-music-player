#ifndef RUNNER_FLUTTER_WINDOW_H_
#define RUNNER_FLUTTER_WINDOW_H_

#include <flutter/basic_message_channel.h>
#include <flutter/dart_project.h>
#include <flutter/encodable_value.h>
#include <flutter/flutter_view_controller.h>

#include <memory>

#include "win32_window.h"

// A window that hosts a Flutter view and remembers its place on the screen.
class FlutterWindow : public Win32Window {
 public:
  // Creates a new FlutterWindow hosting a Flutter view running |project|.
  explicit FlutterWindow(const flutter::DartProject& project);
  virtual ~FlutterWindow();

 protected:
  // Win32Window:
  bool OnCreate() override;
  void OnDestroy() override;
  LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
                         LPARAM const lparam) noexcept override;

 private:
  // Moves the window to where it was when the app was last closed, or to the
  // middle of the screen.
  void RestorePlacement();

  // Remembers where the window is.
  void SavePlacement();

  // How to show the window once Flutter has drawn something.
  int show_command_ = SW_SHOWNORMAL;

  // The project to run.
  flutter::DartProject project_;

  // The Flutter instance hosted by this window.
  std::unique_ptr<flutter::FlutterViewController> flutter_controller_;

  // Tells Dart whether Windows is set to show no animations, which Flutter
  // does not. The other side is lib/core/platform/reduced_motion.dart.
  std::unique_ptr<flutter::BasicMessageChannel<flutter::EncodableValue>>
      reduced_motion_;
};

#endif  // RUNNER_FLUTTER_WINDOW_H_
