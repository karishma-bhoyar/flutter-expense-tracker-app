import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const String _tokenKey = "access_token";
  static const String _usernameKey = "username";
  static const String _emailKey = "email";
  static const String _userIdKey = "user_id";
  static const String _createdAtKey = "created_at";

  // save jwt token
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  // / Get JWT token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> saveUserDetails({
    required String username,
    required String email,
    required int userId,
    required DateTime createdAt,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_usernameKey, username);
    await prefs.setString(_emailKey, email);
    await prefs.setInt(_userIdKey, userId);
    await prefs.setString(_createdAtKey, createdAt.toIso8601String());
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_usernameKey);
  }

  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  // Get User ID
  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userIdKey);
  }

  // Get Account Created Date
  Future<DateTime?> getCreatedAt() async {
    final prefs = await SharedPreferences.getInstance();

    final value = prefs.getString(_createdAtKey);

    if (value == null) return null;

    return DateTime.tryParse(value);
  }

  // // remove token
  // Future<void> removeToken() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.remove(_tokenKey);
  //   await prefs.remove(_usernameKey);
  //   await prefs.remove(_emailKey);
  //   await prefs.remove(_userIdKey);
  //   await prefs.remove(_createdAtKey);
  // }

  // Clear saved login and user data
  Future<void> clearAppData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_usernameKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_userIdKey);
    await prefs.remove(_createdAtKey);
  }

  // Keep existing method for compatibility
  Future<void> removeToken() async {
    await clearAppData();
  }
}
