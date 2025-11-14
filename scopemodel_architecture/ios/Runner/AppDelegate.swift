import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
        
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      GeneratedPluginRegistrant.register(with: self)
      
      if let registrar = self.registrar(forPlugin: "com.example.flutter_native.NativeCommunicationPlugin") {
          NativeCommunicationPlugin.register(with: registrar)
          
          let channel = FlutterMethodChannel(name: NativeCommunicationPlugin.channelName, binaryMessenger: registrar.messenger())
          let plugin = NativeCommunicationPlugin()
          plugin.invokeFlutterMethod(channel: channel)
      }
            
      
      
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
