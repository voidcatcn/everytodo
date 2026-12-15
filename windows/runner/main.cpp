#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <flutter_windows.h>
#include <windows.h>

#include <algorithm>

#include "flutter_window.h"
#include "utils.h"

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  flutter::DartProject project(L"data");

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project);
  constexpr unsigned int kPreferredWidth = 1280;
  constexpr unsigned int kPreferredHeight = 800;
  unsigned int width = kPreferredWidth;
  unsigned int height = kPreferredHeight;
  Win32Window::Point origin(10, 10);

  HMONITOR monitor =
      MonitorFromPoint(POINT{0, 0}, MONITOR_DEFAULTTOPRIMARY);
  MONITORINFO monitor_info{};
  monitor_info.cbSize = sizeof(MONITORINFO);
  if (GetMonitorInfo(monitor, &monitor_info)) {
    const double scale_factor =
        FlutterDesktopGetDpiForMonitor(monitor) / 96.0;
    const RECT work_area = monitor_info.rcWork;
    const int work_width = work_area.right - work_area.left;
    const int work_height = work_area.bottom - work_area.top;
    const int margin = static_cast<int>(24 * scale_factor);
    const int available_width = std::max(1, work_width - 2 * margin);
    const int available_height = std::max(1, work_height - 2 * margin);

    width = std::min(
        kPreferredWidth,
        static_cast<unsigned int>(available_width / scale_factor));
    height = std::min(
        kPreferredHeight,
        static_cast<unsigned int>(available_height / scale_factor));

    const int physical_width = static_cast<int>(width * scale_factor);
    const int physical_height = static_cast<int>(height * scale_factor);
    origin = Win32Window::Point(
        static_cast<unsigned int>(
            (work_area.left + (work_width - physical_width) / 2) /
            scale_factor),
        static_cast<unsigned int>(
            (work_area.top + (work_height - physical_height) / 2) /
            scale_factor));
  }

  Win32Window::Size size(width, height);
  if (!window.Create(L"Every ToDo", origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  return EXIT_SUCCESS;
}
