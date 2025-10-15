import 'package:flutter/foundation.dart';

class User {
  final String email;
  final String name;

  User({required this.email, required this.name});
}

class AuthService extends ChangeNotifier {
  User? _user;
  
  User? get user => _user;
  bool get isAuthenticated => _user != null;

  // Simulate API call for login
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (email.isNotEmpty && password.length >= 6) {
      _user = User(
        email: email,
        name: email.split('@')[0],
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  // Simulate API call for registration
  Future<bool> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      _user = User(
        email: email,
        name: name,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}