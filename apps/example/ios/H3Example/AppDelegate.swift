import UIKit
import React

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    mirrorReactNativeLogsToStandardError()
    return true
  }
}

/**
 * Mirrors every React Native log message to stderr, next to the default `os_log` function.
 * `xcrun devicectl device process launch --console` reads stdout and stderr only, so a device
 * run captures the same lines `logcat` carries on Android.
 */
private func mirrorReactNativeLogsToStandardError() {
  RCTAddLogFunction { _, _, _, _, message in
    guard let message else { return }
    fputs(message + "\n", stderr)
    fflush(stderr)
  }
}
