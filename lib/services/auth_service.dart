import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _userKey = 'wingo_user';
  static const String _isLoggedInKey = 'wingo_is_logged_in';

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson == null) return null;
    
    try {
      final userMap = json.decode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  Future<bool> login(String email, String password) async {
    // Mock login - in production, this would call an API
    final prefs = await SharedPreferences.getInstance();
    final existingUserJson = prefs.getString(_userKey);
    
    if (existingUserJson != null) {
      // User exists, check email matches
      try {
        final userMap = json.decode(existingUserJson) as Map<String, dynamic>;
        if (userMap['email'] == email) {
          await prefs.setBool(_isLoggedInKey, true);
          return true;
        }
      } catch (e) {
        // Invalid data, continue to return false
      }
    }
    
    return false;
  }

  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required int age,
    required String email,
    required String password,
    String? profilePictureUrl,
  }) async {
    // Mock signup - in production, this would call an API
    final prefs = await SharedPreferences.getInstance();
    
    // Check if user already exists
    final existingUserJson = prefs.getString(_userKey);
    if (existingUserJson != null) {
      try {
        final userMap = json.decode(existingUserJson) as Map<String, dynamic>;
        if (userMap['email'] == email) {
          return false; // User already exists
        }
      } catch (e) {
        // Invalid data, continue
      }
    }
    
    // Create new user
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      firstName: firstName,
      lastName: lastName,
      age: age,
      email: email,
      profilePictureUrl: profilePictureUrl,
    );
    
    await prefs.setString(_userKey, json.encode(user.toJson()));
    await prefs.setBool(_isLoggedInKey, true);
    
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
    // Optionally clear user data:
    // await prefs.remove(_userKey);
  }
}
