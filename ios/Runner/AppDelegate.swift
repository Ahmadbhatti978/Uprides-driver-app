import Flutter
import UIKit
import GoogleMaps
import flutter_local_notifications
import app_links
import background_locator_2


  private func registerPlugins(registry: FlutterPluginRegistry) {
    if (!registry.hasPlugin("BackgroundLocatorPlugin")) {
      GeneratedPluginRegistrant.register(with: registry)
    }
  }

@main
@objc class AppDelegate: FlutterAppDelegate {

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

     FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
        GeneratedPluginRegistrant.register(with: registry)
    }


    BackgroundLocatorPlugin.setPluginRegistrantCallback(registerPlugins)

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    }
   // ✅ Check for initial deep link
    if let url = AppLinks.shared.getLink(launchOptions: launchOptions) {
      AppLinks.shared.handleLink(url: url)
      return true // prevent propagation to other plugins
    }
    GeneratedPluginRegistrant.register(with: self)

    // TODO: Add your Google Maps API key
    GMSServices.provideAPIKey("AIzaSyBZ-8DWmwHZb-0EVH5Xo4O922FxzU0u7h8")               // Add this line

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}