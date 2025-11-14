import 'package:shared_preferences/shared_preferences.dart';

class PreferenceManager {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // save data
  static Future<bool> setString(String key, String value) =>
      _prefs.setString(key, value);
  static Future<bool> setInt(String key, int value) =>
      _prefs.setInt(key, value);
  static Future<bool> setBool(String key, bool value) =>
      _prefs.setBool(key, value);

  // read data
  static String getString(String key, [String defaultValue = '']) =>
      _prefs.getString(key) ?? defaultValue;
  static int getInt(String key, [int defaultValue = 0]) =>
      _prefs.getInt(key) ?? defaultValue;
  static bool getBool(String key, [bool defaultValue = false]) =>
      _prefs.getBool(key) ?? defaultValue;

  // remove data
  static Future<bool> remove(String key) => _prefs.remove(key);

  // clear data
  static Future<bool> clear() => _prefs.clear();
}
