import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/api_response.dart';
import 'api_client.dart';

class AuthService {
  static const String _baseUrl =
      'http://localhost:3000'; // Replace with your actual API base URL
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  // Login method with improved error handling
  static Future<String?> login(String email, String password) async {
    final response = await ApiClient.loginUser(email, password);

    if (response.success && response.data != null) {
      // Mock token and user for JSONPlaceholder
      final String token = 'mock_token_${response.data!['id']}';
      final User user = User(
        id: response.data!['id'].toString(),
        name: 'Mock User',
        email: email,
      );

      // Save token and user to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
      await prefs.setString(_userKey, json.encode(user.toJson()));

      return token;
    } else {
      throw Exception(response.message);
    }
  }

  // Logout method
  static Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);

      if (token != null) {
        // Optional: Call logout API
        await http.post(
          Uri.parse('$_baseUrl/auth/logout'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
      }
    } catch (e) {
      // Ignore logout API errors
    } finally {
      // Always clear token and user data from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      await prefs.remove(_userKey);
    }
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }

  // Get stored token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  // Get stored user
  static Future<User?> getStoredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  // Register method with improved error handling
  static Future<String?> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final userData = {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    };

    final response = await ApiClient.registerUser(userData);

    if (response.success && response.data != null) {
      // Mock token and user for JSONPlaceholder
      final String token = 'mock_token_${response.data!['id']}';
      final User user = User(
        id: response.data!['id'].toString(),
        name: name,
        email: email,
      );

      // Save token and user to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
      await prefs.setString(_userKey, json.encode(user.toJson()));

      return token;
    } else {
      throw Exception(response.message);
    }
  }
}
