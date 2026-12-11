import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Travel letters and coordinates are device-local; exclude app documents from backup.
    if var documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
      var values = URLResourceValues()
      values.isExcludedFromBackup = true
      try? documents.setResourceValues(values)
    }
    GeneratedPluginRegistrant.register(with: self)
    UNUserNotificationCenter.current().delegate = self
    if let controller = window?.rootViewController as? FlutterViewController {
      FlutterMethodChannel(name: "dear_trip/notifications", binaryMessenger: controller.binaryMessenger)
        .setMethodCallHandler { call, result in
          guard call.method == "openSettings" else {
            result(FlutterMethodNotImplemented)
            return
          }
          let address: String
          if #available(iOS 16.0, *) {
            address = UIApplication.openNotificationSettingsURLString
          } else {
            address = UIApplication.openSettingsURLString
          }
          if let url = URL(string: address) {
            UIApplication.shared.open(url) { _ in result(nil) }
          } else { result(nil) }
        }
      FlutterMethodChannel(name: "dear_trip/timezone", binaryMessenger: controller.binaryMessenger)
        .setMethodCallHandler { call, result in
          if call.method == "deviceTimezone" { result(TimeZone.current.identifier) }
          else { result(FlutterMethodNotImplemented) }
        }
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
