import Flutter
import UIKit

public class SwiftAppIconProviderPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "app_icon_provider", binaryMessenger: registrar.messenger())
    let instance = SwiftAppIconProviderPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "getAppIcon" {
      guard let data = Self.primaryIconPng() else {
        result(FlutterError(code: "ICON_FETCH_FAILED", message: "无法读取应用图标", details: nil))
        return
      }
      result(FlutterStandardTypedData(bytes: data))
    } else {
      result(FlutterMethodNotImplemented)
    }
  }

  private static func primaryIconPng() -> Data? {
    guard
      let iconsDict = Bundle.main.infoDictionary?["CFBundleIcons"] as? [String: Any],
      let primary = iconsDict["CFBundlePrimaryIcon"] as? [String: Any],
      let iconFiles = primary["CFBundleIconFiles"] as? [String],
      let iconName = iconFiles.last,
      let image = UIImage(named: iconName)
    else {
      return nil
    }
    return image.pngData()
      ?? image.resize(to: CGSize(width: image.size.width, height: image.size.height)).pngData()
  }
}

private extension UIImage {
  func resize(to size: CGSize) -> UIImage {
    let format = UIGraphicsImageRendererFormat.default()
    format.opaque = false
    let renderer = UIGraphicsImageRenderer(size: size, format: format)
    return renderer.image { _ in
      self.draw(in: CGRect(origin: .zero, size: size))
    }
  }
}
