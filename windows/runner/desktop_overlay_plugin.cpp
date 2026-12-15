#include "desktop_overlay_plugin.h"

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <flutter/standard_method_codec.h>
#include <windows.h>

#include <memory>

namespace {

constexpr char kChannelName[] = "every_todo/desktop_overlay_native";

class EveryTodoDesktopOverlayPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows* registrar);

  explicit EveryTodoDesktopOverlayPlugin(
      flutter::PluginRegistrarWindows* registrar);
  ~EveryTodoDesktopOverlayPlugin() override;

 private:
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue>& method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);

  HWND GetTopLevelWindow() const {
    flutter::FlutterView* view = registrar_->GetView();
    if (view == nullptr) return nullptr;
    return GetAncestor(view->GetNativeWindow(), GA_ROOT);
  }

  void ShapeCard(bool urgent, int radius) {
    HWND window = GetTopLevelWindow();
    if (window == nullptr) return;

    LONG_PTR style = GetWindowLongPtr(window, GWL_STYLE);
    style &= ~(WS_CAPTION | WS_THICKFRAME | WS_MINIMIZEBOX | WS_MAXIMIZEBOX |
               WS_SYSMENU);
    style |= WS_POPUP;
    SetWindowLongPtr(window, GWL_STYLE, style);

    LONG_PTR ex_style = GetWindowLongPtr(window, GWL_EXSTYLE);
    ex_style = (ex_style | WS_EX_TOOLWINDOW) & ~WS_EX_APPWINDOW;
    SetWindowLongPtr(window, GWL_EXSTYLE, ex_style);
    SetWindowPos(window, HWND_TOPMOST, 0, 0, 0, 0,
                 SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE |
                     SWP_FRAMECHANGED);

    if (urgent) {
      SetWindowRgn(window, nullptr, TRUE);
      return;
    }

    RECT rect{};
    if (!GetWindowRect(window, &rect)) return;
    const int width = rect.right - rect.left;
    const int height = rect.bottom - rect.top;
    const UINT dpi = GetDpiForWindow(window);
    const int radius_px = MulDiv(radius, static_cast<int>(dpi), 96);
    HRGN region = CreateRoundRectRgn(0, 0, width + 1, height + 1,
                                     radius_px * 2, radius_px * 2);
    if (region != nullptr) {
      SetWindowRgn(window, region, TRUE);
    }
  }

  flutter::PluginRegistrarWindows* registrar_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

void EveryTodoDesktopOverlayPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar) {
  auto plugin = std::make_unique<EveryTodoDesktopOverlayPlugin>(registrar);
  registrar->AddPlugin(std::move(plugin));
}

EveryTodoDesktopOverlayPlugin::EveryTodoDesktopOverlayPlugin(
    flutter::PluginRegistrarWindows* registrar)
    : registrar_(registrar) {
  channel_ = std::make_unique<
      flutter::MethodChannel<flutter::EncodableValue>>(
      registrar->messenger(), kChannelName,
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const auto& call, auto result) {
        HandleMethodCall(call, std::move(result));
      });
}

EveryTodoDesktopOverlayPlugin::~EveryTodoDesktopOverlayPlugin() {
  channel_ = nullptr;
}

void EveryTodoDesktopOverlayPlugin::HandleMethodCall(
    const flutter::MethodCall<flutter::EncodableValue>& method_call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (method_call.method_name() != "shapeCard") {
    result->NotImplemented();
    return;
  }

  bool urgent = false;
  int radius = 28;
  if (const auto* arguments =
          std::get_if<flutter::EncodableMap>(method_call.arguments())) {
    const auto urgent_it =
        arguments->find(flutter::EncodableValue("urgent"));
    if (urgent_it != arguments->end()) {
      if (const auto* value = std::get_if<bool>(&urgent_it->second)) {
        urgent = *value;
      }
    }
    const auto radius_it =
        arguments->find(flutter::EncodableValue("radius"));
    if (radius_it != arguments->end()) {
      if (const auto* value = std::get_if<int>(&radius_it->second)) {
        radius = *value;
      }
    }
  }

  ShapeCard(urgent, radius);
  result->Success(flutter::EncodableValue(true));
}

}  // namespace

void RegisterEveryTodoDesktopOverlayPlugin(flutter::PluginRegistry* registry) {
  auto* registrar = flutter::PluginRegistrarManager::GetInstance()
                        ->GetRegistrar<flutter::PluginRegistrarWindows>(
                            registry->GetRegistrarForPlugin(
                                "EveryTodoDesktopOverlayPlugin"));
  EveryTodoDesktopOverlayPlugin::RegisterWithRegistrar(registrar);
}
