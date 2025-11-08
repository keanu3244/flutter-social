import Flutter
import UIKit
import ScreenProtectorKit

public class FlutterScreenShotPlugin: NSObject, FlutterPlugin {

  private var screenProtectorKit: ScreenProtectorKit? = nil
  private static var channel: FlutterMethodChannel? = nil
  static private var preventScreenShot: Bool = false

  init(screenProtectorKit: ScreenProtectorKit? = nil) {
      self.screenProtectorKit = screenProtectorKit
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_screen_shot", binaryMessenger: registrar.messenger())

    let window = UIApplication.shared.delegate?.window

    let screenProtectorKit = ScreenProtectorKit(window: window as? UIWindow)
    screenProtectorKit.configurePreventionScreenshot()

    let instance = FlutterScreenShotPlugin(screenProtectorKit: screenProtectorKit)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        if (call.method == "screenshotOff") {
            FlutterScreenShotPlugin.preventScreenShot = false
               shotOff()

           } else if (call.method == "screenshotOn") {
               FlutterScreenShotPlugin.preventScreenShot = true
               shotOn()
           } else if (call.method == "toggleScreenshot") {
               FlutterScreenShotPlugin.preventScreenShot = !FlutterScreenShotPlugin.preventScreenShot;
               FlutterScreenShotPlugin.preventScreenShot ? shotOn() : shotOff()
           }
           result(true)
       }

       private func shotOff() {
           screenProtectorKit?.enabledPreventScreenshot()
       }

       private func shotOn() {

           screenProtectorKit?.disablePreventScreenshot()
       }

       deinit {
           screenProtectorKit?.removeAllObserver()
       }
}
