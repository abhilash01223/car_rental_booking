import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

/// Authentication Provider
/// Manages user authentication state using Provider pattern
/// Handles login, logout, and user session management
class AuthProvider with ChangeNotifier {
  UserModel? _currentUser;
  bool _isAuthenticated = false;

  /// Get current logged-in user
  UserModel? get currentUser => _currentUser;

  /// Check if user is authenticated
  bool get isAuthenticated => _isAuthenticated;

  /// Mock login function
  /// In a real app, this would connect to a backend API
  Future<bool> login(String email, String password) async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock validation - accept any email/password for demo
      if (email.isNotEmpty && password.isNotEmpty) {
        _currentUser = UserModel(
          id: '1',
          name: 'Abhilash',
          email: email,
          phone: '+91 9876543210',
          profileImageUrl: null,
        );
        _isAuthenticated = true;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  /// Mock signup function
  Future<bool> signup(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock user creation
      if (name.isNotEmpty &&
          email.isNotEmpty &&
          phone.isNotEmpty &&
          password.isNotEmpty) {
        _currentUser = UserModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          email: email,
          phone: phone,
          profileImageUrl: null,
        );
        _isAuthenticated = true;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Signup error: $e');
      return false;
    }
  }

  /// Logout function
  void logout() {
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  /// Update user profile
  void updateUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }
}
