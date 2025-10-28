import 'package:flutter/foundation.dart';

/// Service quản lý authentication
class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _currentUser;

  // Credentials tạm thời (hash trong production nên dùng secure storage)
  static const String _username = 'admin';
  static const String _password = 'password';

  bool get isAuthenticated => _isAuthenticated;
  String? get currentUser => _currentUser;

  /// Login với username và password
  Future<bool> login(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (username == _username && password == _password) {
      _isAuthenticated = true;
      _currentUser = username;
      notifyListeners();
      return true;
    }

    return false;
  }

  /// Logout
  Future<void> logout() async {
    _isAuthenticated = false;
    _currentUser = null;
    notifyListeners();
  }

  /// Check if user is logged in
  bool checkAuth() {
    return _isAuthenticated;
  }
}
