#include "flutter_window.h"

#include <flutter/standard_message_codec.h>
#include <flutter_windows.h>

#include <algorithm>
#include <optional>

#include "flutter/generated_plugin_registrant.h"

namespace {

// The place in the registry that keeps the position of the window between two
// launches.
constexpr const wchar_t kRegistryKey[] = L"Software\\com.example.tempoweather";
constexpr const wchar_t kPlacementValue[] = L"WindowPlacement";

// The smallest phone the interface is made for, in logical pixels.
constexpr int kMinimumWidth = 360;
constexpr int kMinimumHeight = 480;

// Whether "Animation effects" is switched off in the settings of Windows.
flutter::EncodableValue ReducesMotion() {
  BOOL has_animations = TRUE;
  ::SystemParametersInfoW(SPI_GETCLIENTAREAANIMATION, 0, &has_animations, 0);
  return flutter::EncodableValue(has_animations == FALSE);
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RestorePlacement();
  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  reduced_motion_ =
      std::make_unique<flutter::BasicMessageChannel<flutter::EncodableValue>>(
          flutter_controller_->engine()->messenger(), "tempo/reduced-motion",
          &flutter::StandardMessageCodec::GetInstance());
  reduced_motion_->SetMessageHandler(
      [](const auto&, const auto& reply) { reply(ReducesMotion()); });
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    ::ShowWindow(GetHandle(), show_command_);
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::RestorePlacement() {
  HWND window = GetHandle();
  WINDOWPLACEMENT placement{};
  DWORD size = sizeof(placement);
  LSTATUS result = ::RegGetValueW(HKEY_CURRENT_USER, kRegistryKey,
                                  kPlacementValue, RRF_RT_REG_BINARY, nullptr,
                                  &placement, &size);
  if (result == ERROR_SUCCESS && size == sizeof(placement) &&
      placement.length == sizeof(placement)) {
    // A window that was minimized comes back in its normal size.
    show_command_ = placement.showCmd == SW_SHOWMAXIMIZED ? SW_SHOWMAXIMIZED
                                                          : SW_SHOWNORMAL;
    placement.showCmd = SW_HIDE;
    // Windows moves the window back if its screen is gone. On the way to a
    // screen with another scale, the window is scaled as well. The second call
    // undoes that.
    ::SetWindowPlacement(window, &placement);
    ::SetWindowPlacement(window, &placement);
    return;
  }

  MONITORINFO monitor{};
  monitor.cbSize = sizeof(monitor);
  RECT frame{};
  if (!::GetWindowRect(window, &frame) ||
      !::GetMonitorInfo(::MonitorFromWindow(window, MONITOR_DEFAULTTONEAREST),
                        &monitor)) {
    return;
  }
  const RECT& area = monitor.rcWork;
  const LONG area_width = area.right - area.left;
  const LONG area_height = area.bottom - area.top;
  const LONG width = std::min(frame.right - frame.left, area_width);
  const LONG height = std::min(frame.bottom - frame.top, area_height);
  ::SetWindowPos(window, nullptr, area.left + (area_width - width) / 2,
                 area.top + (area_height - height) / 2, width, height,
                 SWP_NOZORDER | SWP_NOACTIVATE);
}

void FlutterWindow::SavePlacement() {
  WINDOWPLACEMENT placement{};
  placement.length = sizeof(placement);
  if (::GetWindowPlacement(GetHandle(), &placement)) {
    ::RegSetKeyValueW(HKEY_CURRENT_USER, kRegistryKey, kPlacementValue,
                      REG_BINARY, &placement, sizeof(placement));
  }
}

void FlutterWindow::OnDestroy() {
  reduced_motion_ = nullptr;
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;

    case WM_SETTINGCHANGE:
      if (reduced_motion_) {
        reduced_motion_->Send(ReducesMotion());
      }
      break;

    case WM_GETMINMAXINFO: {
      const double scale = FlutterDesktopGetDpiForHWND(hwnd) / 96.0;
      auto info = reinterpret_cast<MINMAXINFO*>(lparam);
      info->ptMinTrackSize.x = static_cast<LONG>(kMinimumWidth * scale);
      info->ptMinTrackSize.y = static_cast<LONG>(kMinimumHeight * scale);
      return 0;
    }

    case WM_CLOSE:
      SavePlacement();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
