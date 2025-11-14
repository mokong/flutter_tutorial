import 'package:flutter/services.dart';

class NativeCommunication {
  static const MethodChannel _methodChannel = MethodChannel(
    "com.example.flutter_native/methods",
  );

  static Future<String?> getDeviceModel() async {
    try {
      final String? result = await _methodChannel.invokeMethod(
        'getDeviceModel',
      );
      return result;
    } on PlatformException catch (e) {
      print("Failed to get device model: '${e.message}'.");
      return null;
    }
  }

  static void registerMethodCallHandler() {
    _methodChannel.setMethodCallHandler((MethodCall call) async {
      switch (call.method) {
        case 'showToast':
          String message = call.arguments as String;
          print('原生调用Flutter显示Toast: $message');
          return 'Toast显示成功';
        default:
          throw PlatformException(
            code: 'UNKNOWN_METHOD',
            message: '未知方法： ${call.method}',
          );
      }
    });
  }
}
