import 'dart:convert';

/// Profile for a Learner capturing basic personal information, interests,
/// preferred traditional skills, and learning goals.
class LearnerProfile {
  const LearnerProfile({
    required this.fullName,
    required this.location,
    required this.preferredLanguage,
    required this.interests,
    required this.preferredSkills,
    required this.learningGoals,
    required this.updatedAt,
  });

  final String fullName;
  final String location;
  final String preferredLanguage;
  final List<String> interests;
  final List<String> preferredSkills;
  final String learningGoals;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'location': location,
      'preferredLanguage': preferredLanguage,
      'interests': interests,
      'preferredSkills': preferredSkills,
      'learningGoals': learningGoals,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory LearnerProfile.fromJson(Map<String, dynamic> json) {
    return LearnerProfile(
      fullName: json['fullName'] as String? ?? '',
      location: json['location'] as String? ?? '',
      preferredLanguage: json['preferredLanguage'] as String? ?? '',
      interests: (json['interests'] as List<dynamic>?)
              ?.whereType<String>()
              .toList() ??
          const [],
      preferredSkills: (json['preferredSkills'] as List<dynamic>?)
              ?.whereType<String>()
              .toList() ??
          const [],
      learningGoals: json['learningGoals'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  String encode() => jsonEncode(toJson());

  static LearnerProfile? decode(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    return LearnerProfile.fromJson(decoded);
  }
}
