import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class UserService {
  static const String _baseUrl =
      'http://localhost:3000'; // Replace with your actual API base URL
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  // Get stored user data
  static Future<User?> getStoredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  // Save user data to SharedPreferences
  static Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toJson()));
  }

  // Mock update user profile - simulates API call
  static Future<User> updateUser({
    required String userId,
    required String name,
    required String email,
    String? photoUrl,
    Map<String, String>? address, // added address parameter
    List<Map<String, String>>?
        paymentMethods, // added payment methods parameter
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Get current user data
    final currentUser = await getStoredUser();
    if (currentUser == null) {
      throw Exception('No user data found');
    }

    // Create updated user
    final updatedUser = User(
      id: currentUser.id,
      email: email,
      name: name,
      avatarUrl: photoUrl ?? currentUser.avatarUrl,
      address: address ?? currentUser.address, // pass address to User model
      paymentMethods: paymentMethods ??
          currentUser.paymentMethods, // pass payment methods to User model
    );

    // Save updated user data
    await _saveUser(updatedUser);

    return updatedUser;
  }

  // Mock upload profile photo - simulates API call
  static Future<String> uploadPhoto(File imageFile) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock photo URL
    final photoUrl =
        'https://example.com/uploads/photo_${DateTime.now().millisecondsSinceEpoch}.jpg';

    return photoUrl;
  }

  // Get current user from API (optional, for fresh data)
  static Future<User> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);

    if (token == null) {
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/api/user/me'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final User user = User.fromJson(data['user']);

      // Update stored user data
      await _saveUser(user);

      return user;
    } else {
      throw Exception('Failed to get user data');
    }
  }
}
