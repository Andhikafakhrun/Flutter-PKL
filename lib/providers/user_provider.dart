import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  // Load user data from SharedPreferences
  Future<void> loadUser() async {
    _user = await UserService.getStoredUser();
    notifyListeners();
  }

  // Update user profile
  Future<void> updateProfile({
    required String userId,
    required String name,
    required String email,
    String? photoUrl,
    Map<String, String>? address, // added address parameter
    List<Map<String, String>>?
        paymentMethods, // added payment methods parameter
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await UserService.updateUser(
        userId: userId,
        name: name,
        email: email,
        photoUrl: photoUrl,
        address: address, // pass address parameter to user service
        paymentMethods:
            paymentMethods, // pass payment methods parameter to user service
      );
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update profile photo
  Future<String> updateProfilePhoto(String imagePath) async {
    _isLoading = true;
    notifyListeners();

    try {
      final photoUrl = await UserService.uploadPhoto(File(imagePath));
      if (_user != null) {
        _user = User(
          id: _user!.id,
          email: _user!.email,
          name: _user!.name,
          avatarUrl: photoUrl,
        );
        notifyListeners();
      }
      return photoUrl;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Refresh user data from API
  Future<void> refreshUser() async {
    try {
      _user = await UserService.getCurrentUser();
      notifyListeners();
    } catch (e) {
      // If API fails, keep current data
      debugPrint('Failed to refresh user: $e');
    }
  }

  // Clear user data (logout)
  void clearUser() {
    _user = null;
    notifyListeners();
  }
}
