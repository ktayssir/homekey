enum UserType {
  student, // ← AJOUTEZ CETTE LIGNE
  owner,
  tenant,
  agent,
}

class User {
  final String id;
  final String email;
  final String fullName;
  final String phone;
  final UserType userType;
  final DateTime createdAt;
  final DateTime? updatedAt;

  User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.userType,
    required this.createdAt,
    this.updatedAt,
  });

  // Convertir depuis JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      phone: json['phone'] ?? '',
      userType: _parseUserType(json['userType']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  // Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'phone': phone,
      'userType': _userTypeToString(userType),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Helper methods
  static UserType _parseUserType(String type) {
    switch (type) {
      case 'student':
        return UserType.student;
      case 'owner':
        return UserType.owner;
      case 'tenant':
        return UserType.tenant;
      case 'agent':
        return UserType.agent;
      default:
        return UserType.student; // Valeur par défaut
    }
  }

  static String _userTypeToString(UserType type) {
    switch (type) {
      case UserType.student:
        return 'student';
      case UserType.owner:
        return 'owner';
      case UserType.tenant:
        return 'tenant';
      case UserType.agent:
        return 'agent';
    }
  }

  // Getters utiles
  bool get isStudent => userType == UserType.student;
  bool get isOwner => userType == UserType.owner;
  bool get isTenant => userType == UserType.tenant;
  bool get isAgent => userType == UserType.agent;

  @override
  String toString() {
    return 'User(id: $id, email: $email, fullName: $fullName, userType: $userType)';
  }
}
