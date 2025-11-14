import 'package:shared_preferences/shared_preferences.dart';

abstract interface class LocalStorage {
  Future<void> init();

  bool get isCelsius;
  Future<void> setIsCelsius(bool isCelsius);
}

class SharedPrefsStorage implements LocalStorage {
  static const isCelsiusKey = 'isCelsius';
  static const latitudeKey = 'latitude';
  static const longitudeKey = 'longitude';

  late SharedPreferences prefs;

  @override
  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  bool get isCelsius => prefs.getBool(isCelsiusKey) ?? true;

  @override
  Future<void> setIsCelsius(bool isCelsius) async {
    await prefs.setBool(isCelsiusKey, isCelsius);
  }
}
