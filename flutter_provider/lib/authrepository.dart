import 'package:flutter_provider/preferencemanager.dart';

class AuthRepository {
  static const String _keyToken = 'auth_token';
  static const String _keyUserId = 'user_id';

  static Future<void> saveAuthData(String token, int userId) async {
    await PreferenceManager.setString(_keyToken, token);
    await PreferenceManager.setInt(_keyUserId, userId);
  }

  static String? getToken() => PreferenceManager.getString(_keyToken);

  static Future<void> removeAuthData() async {
    await PreferenceManager.remove(_keyToken);
    await PreferenceManager.remove(_keyUserId);
  }
}
