import 'package:flutter/foundation.dart';
import 'package:homekey/models/user.dart';
import 'package:homekey/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentUser = await _authService.getCurrentUser();
      _error = null;
    } catch (e) {
      _error = 'Erreur lors du chargement de l\'utilisateur: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserType userType,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _authService.register(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        userType: userType,
      );

      if (success) {
        _currentUser = await _authService.getCurrentUser();
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _authService.login(email, password);

      if (success) {
        _currentUser = await _authService.getCurrentUser();
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
      _currentUser = null;
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors de la déconnexion: $e';
    }
  }

  Future<bool> updateProfile({
    String? fullName,
    String? phone,
  }) async {
    if (_currentUser == null) {
      _error = 'Aucun utilisateur connecté';
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _authService.updateProfile(
        userId: _currentUser!.id,
        fullName: fullName,
        phone: phone,
      );

      if (success) {
        _currentUser = await _authService.getCurrentUser();
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
