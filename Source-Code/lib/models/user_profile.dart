import 'dart:convert';

enum UserRole {
  artisan('Artisan', 'Share traditional skills & crafts'),
  learner('Learner', 'Discover & practice heritage skills');

  const UserRole(this.label, this.description);

  final String label;
  final String description;

  static UserRole fromName(String? value) {
    for (final role in UserRole.values) {
      if (role.name == value) {
        return role;
      }
    }
    return UserRole.learner;
  }
}

/// Offline-safe user profile (passwords are intentionally never persisted).
class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.createdAt,
  });

  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      role: UserRole.fromName(json['role'] as String?),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  String encode() => jsonEncode(toJson());

  static UserProfile? decode(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    return UserProfile.fromJson(decoded);
  }
}
