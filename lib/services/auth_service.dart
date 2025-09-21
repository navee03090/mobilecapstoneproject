import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _isLoggedInKey = 'is_logged_in';

  // Sign up functionality
  static Future<bool> signUp(
    String username,
    String email,
    String password,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Check if user already exists
      final existingUsers = prefs.getStringList('users') ?? [];
      for (String userJson in existingUsers) {
        final user = User.fromJson(
          Map<String, dynamic>.from(
            Map<String, dynamic>.from(
              userJson
                  .split(',')
                  .asMap()
                  .map((i, v) => MapEntry(v.split(':')[0], v.split(':')[1])),
            ),
          ),
        );
        if (user.email == email) {
          return false; // User already exists
        }
      }

      // Create new user
      final newUser = User(
        username: username,
        email: email,
        password: password,
      );
      existingUsers.add(
        'username:${newUser.username},email:${newUser.email},password:${newUser.password}',
      );

      await prefs.setStringList('users', existingUsers);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Login functionality
  static Future<bool> login(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existingUsers = prefs.getStringList('users') ?? [];

      for (String userJson in existingUsers) {
        final parts = userJson.split(',');
        final userData = <String, String>{};
        for (String part in parts) {
          final keyValue = part.split(':');
          if (keyValue.length == 2) {
            userData[keyValue[0]] = keyValue[1];
          }
        }

        if (userData['email'] == email && userData['password'] == password) {
          // Store current user and login status
          await prefs.setString(_userKey, userJson);
          await prefs.setBool(_isLoggedInKey, true);
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  // Get current user
  static Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      final parts = userJson.split(',');
      final userData = <String, String>{};
      for (String part in parts) {
        final keyValue = part.split(':');
        if (keyValue.length == 2) {
          userData[keyValue[0]] = keyValue[1];
        }
      }
      return User(
        username: userData['username'] ?? '',
        email: userData['email'] ?? '',
        password: userData['password'] ?? '',
      );
    }
    return null;
  }

  // Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.setBool(_isLoggedInKey, false);
  }
}
