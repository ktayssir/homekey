import 'dart:convert';
import 'package:homekey/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';

  // Simuler une base de données d'utilisateurs
  final List<Map<String, dynamic>> _mockUsers = [
    {
      'id': '1',
      'email': 'admin@homekey.com',
      'password': 'password123',
      'fullName': 'Admin User',
      'phone': '+1234567890',
      'userType': 'owner',
      'createdAt': '2024-01-01T00:00:00.000Z',
    },
  ];

  Future<SharedPreferences> get _prefs async {
    return await SharedPreferences.getInstance();
  }

  // Inscription
  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserType userType,
  }) async {
    // Simuler un délai réseau
    await Future.delayed(const Duration(seconds: 1));

    // Vérifier si l'email existe déjà
    if (_mockUsers.any((user) => user['email'] == email)) {
      throw Exception('Un compte avec cet email existe déjà');
    }

    // Créer un nouvel utilisateur
    final newUser = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'email': email,
      'password': password, // En production, hasher le mot de passe
      'fullName': fullName,
      'phone': phone,
      'userType': _userTypeToString(userType),
      'createdAt': DateTime.now().toIso8601String(),
    };

    _mockUsers.add(newUser);

    // Sauvegarder l'utilisateur connecté
    final user = User.fromJson(newUser);
    await _saveUser(user);
    await _saveToken('mock_jwt_token_${user.id}');

    return true;
  }

  // Connexion
  Future<bool> login(String email, String password) async {
    // Simuler un délai réseau
    await Future.delayed(const Duration(seconds: 1));

    // Chercher l'utilisateur
    final userData = _mockUsers.firstWhere(
      (user) => user['email'] == email && user['password'] == password,
      orElse: () => {},
    );

    if (userData.isEmpty) {
      throw Exception('Email ou mot de passe incorrect');
    }

    // Sauvegarder l'utilisateur connecté
    final user = User.fromJson(userData);
    await _saveUser(user);
    await _saveToken('mock_jwt_token_${user.id}');

    return true;
  }

  // Déconnexion
  Future<void> logout() async {
    final prefs = await _prefs;
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }

  // Obtenir l'utilisateur actuel
  Future<User?> getCurrentUser() async {
    final prefs = await _prefs;
    final userJson = prefs.getString(_userKey);

    if (userJson != null) {
      try {
        final userData = json.decode(userJson);
        return User.fromJson(userData);
      } catch (e) {
        print('Erreur lors du parsing de l\'utilisateur: $e');
        return null;
      }
    }
    return null;
  }

  // Mettre à jour le profil
  Future<bool> updateProfile({
    required String userId,
    String? fullName,
    String? phone,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    // Trouver l'utilisateur dans la liste mock
    final userIndex = _mockUsers.indexWhere((user) => user['id'] == userId);

    if (userIndex == -1) {
      throw Exception('Utilisateur non trouvé');
    }

    // Mettre à jour les champs
    if (fullName != null) {
      _mockUsers[userIndex]['fullName'] = fullName;
    }
    if (phone != null) {
      _mockUsers[userIndex]['phone'] = phone;
    }
    _mockUsers[userIndex]['updatedAt'] = DateTime.now().toIso8601String();

    // Mettre à jour le stockage local
    final updatedUser = User.fromJson(_mockUsers[userIndex]);
    await _saveUser(updatedUser);

    return true;
  }

  // Vérifier si l'utilisateur est connecté
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }

  // Obtenir le token
  Future<String?> getToken() async {
    final prefs = await _prefs;
    return prefs.getString(_tokenKey);
  }

  // Méthodes privées
  Future<void> _saveUser(User user) async {
    final prefs = await _prefs;
    await prefs.setString(_userKey, json.encode(user.toJson()));
  }

  Future<void> _saveToken(String token) async {
    final prefs = await _prefs;
    await prefs.setString(_tokenKey, token);
  }

  String _userTypeToString(UserType type) {
    switch (type) {
      case UserType.student: // ← AJOUTEZ CE CAS
        return 'student';
      case UserType.owner:
        return 'owner';
      case UserType.tenant:
        return 'tenant';
      case UserType.agent:
        return 'agent';
    }
  }

  // Méthode pour réinitialiser (débogage)
  Future<void> clearAllData() async {
    final prefs = await _prefs;
    await prefs.clear();
    _mockUsers.clear();
    _mockUsers.addAll([
      {
        'id': '1',
        'email': 'admin@homekey.com',
        'password': 'password123',
        'fullName': 'Admin User',
        'phone': '+1234567890',
        'userType': 'owner',
        'createdAt': '2024-01-01T00:00:00.000Z',
      },
    ]);
  }
}
