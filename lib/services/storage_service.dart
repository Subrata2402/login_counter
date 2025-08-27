import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:login_counter/models/user.dart';

class StorageService {
  static const String _userKey = 'user_data';
  static const String _tokenKey = 'access_token';
  static const String _isLoggedInKey = 'is_logged_in';

  // Save user data and token
  static Future<void> saveUserSession({
    required User user,
    required String accessToken,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    await prefs.setString(_tokenKey, accessToken);
    await prefs.setBool(_isLoggedInKey, true);
  }

  // Get saved user data
  static Future<User?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  // Get saved access token
  static Future<String?> getSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  // Clear all saved data (logout)
  static Future<void> clearUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
    await prefs.setBool(_isLoggedInKey, false);
  }

  // Update user data
  static Future<void> updateUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }
}
