import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthService with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  Future<void> login(String email, String password, UserType type) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));

    // Mock user data - replace with actual authentication
    _currentUser = User(
      id: '1',
      name: type == UserType.staff ? 'Sarah Johnson' : 'Jennifer Smith',
      email: email,
      type: type,
      childrenIds: type == UserType.parent ? ['1', '2'] : null,
      facility: 'Springfield Daycare',
      phone: '(555) 999-0000',
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }
}