import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class TokenStorageService {
  static const String _tokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';

  final SharedPreferences _prefs;

  TokenStorageService(this._prefs);

  /// Save the authentication token
  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  /// Get the saved authentication token
  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  /// Save user data as JSON string
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    final userDataJson = json.encode(userData);
    await _prefs.setString(_userDataKey, userDataJson);
  }

  /// Get saved user data
  Map<String, dynamic>? getUserData() {
    final userDataString = _prefs.getString(_userDataKey);
    if (userDataString != null) {
      try {
        return json.decode(userDataString) as Map<String, dynamic>;
      } catch (e) {
        // If JSON parsing fails, return null
        return null;
      }
    }
    return null;
  }

  /// Clear all authentication data
  Future<void> clearAuthData() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userDataKey);
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return getToken() != null;
  }
}
