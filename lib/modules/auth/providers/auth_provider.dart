import 'package:flutter/foundation.dart';
import '../../../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  // Dummy authentication - Replace with real API
  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _user = User(
        id: '1',
        name: 'John Doe',
        email: email,
        phone: '+1 234 567 8900',
        createdAt: DateTime.now(),
        addresses: [],
        favoriteMenuItems: [],
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to sign in';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUp(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _user = User(
        id: '1',
        name: name,
        email: email,
        createdAt: DateTime.now(),
        addresses: [],
        favoriteMenuItems: [],
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to sign up';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    _user = null;
    notifyListeners();
  }

  Future<bool> resetPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to reset password';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void toggleFavorite(String menuItemId) {
    if (_user == null) return;

    final favorites = List<String>.from(_user!.favoriteMenuItems);
    if (favorites.contains(menuItemId)) {
      favorites.remove(menuItemId);
    } else {
      favorites.add(menuItemId);
    }

    _user = User(
      id: _user!.id,
      name: _user!.name,
      email: _user!.email,
      phone: _user!.phone,
      profileImage: _user!.profileImage,
      createdAt: _user!.createdAt,
      addresses: _user!.addresses,
      favoriteMenuItems: favorites,
    );

    notifyListeners();
  }

  bool isFavorite(String menuItemId) {
    return _user?.favoriteMenuItems.contains(menuItemId) ?? false;
  }
}
