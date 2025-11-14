//
//  NativeCommunicationPlugin.swift
//  Runner
//
//  Created by wangdeliang on 2025/11/12.
//

import Foundation
import Flutter

class NativeCommunicationPlugin: NSObject, FlutterPlugin {
    
    static let channelName = "com.example.flutter_native/method"
    
    static func register(with registrar: any FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: channelName,
                                           binaryMessenger: registrar.messenger())
        let instance = NativeCommunicationPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
            case "getDeviceModel":
                let deviceModel = UIDevice.current.model
                result(deviceModel)
            case "showToast":
                if let message = call.arguments as? String {
                    print("Flutter 回调原生：\(message)")
                    result("Toast已显示")
                }
            default:
                result(FlutterMethodNotImplemented)
        }
    }
    
    func invokeFlutterMethod(channel: FlutterMethodChannel) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 3) {
            channel.invokeMethod("showToast", arguments: "来自iOS原生的提示") { flutterResult in
                if let result = flutterResult as? String {
                    print("iOS原生的提示:\(result)")
                }
            }
        }

    }
}
