import UIKit
import Flutter
import FirebaseCore
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
override func application(
 _ application: UIApplication,
 didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
) -> Bool {
//    GeneratedPluginRegistrant.register(with: self)
   FirebaseApp.configure() //add this before the code below
   GeneratedPluginRegistrant.register(with: self)
   // TODO: Add your Google Maps API key
   GMSServices.provideAPIKey("AIzaSyAg-9CGvyzupKzg1oIftmolTbf4dBiI43M")

 return super.application(application, didFinishLaunchingWithOptions: launchOptions)
}
}
//import UIKit
//import Flutter
//import FirebaseCore
//import FirebaseMessaging
//import GoogleMaps
//
//@UIApplicationMain
//@objc class AppDelegate: FlutterAppDelegate {
//    override func application(
//        _ application: UIApplication,
//        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//    ) -> Bool {
//        FirebaseApp.configure()
//        GeneratedPluginRegistrant.register(with: self)
//        GMSServices.provideAPIKey("AIzaSyAg-9CGvyzupKzg1oIftmolTbf4dBiI43M")
//        
//        // Request permission for push notifications
//        if #available(iOS 10.0, *) {
//            UNUserNotificationCenter.current().delegate = self
//            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
//            UNUserNotificationCenter.current().requestAuthorization(
//                options: authOptions,
//                completionHandler: { _, _ in }
//            )
//        } else {
//            let settings: UIUserNotificationSettings =
//            UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
//            application.registerUserNotificationSettings(settings)
//        }
//
//        application.registerForRemoteNotifications()
//        Messaging.messaging().delegate = self
//
//        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//    }
//
//    override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
//        Messaging.messaging().apnsToken = deviceToken
//    }
//}
