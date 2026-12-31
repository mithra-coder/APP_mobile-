import 'dart:convert';

/// Detailed profile for an Artisan showcasing their photo, craft, experience,
/// location, language, and short biography.
class ArtisanProfile {
  const ArtisanProfile({
    required this.photoSource,
    required this.traditionalSkill,
    required this.experienceYears,
    required this.location,
    required this.language,
    required this.bio,
    required this.updatedAt,
  });

  /// Optional image URL/path, or a preset avatar key (e.g. 'preset:weaver').
  final String photoSource;
  final String traditionalSkill;
  final int experienceYears;
  final String location;
  final String language;
  final String bio;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'photoSource': photoSource,
      'traditionalSkill': traditionalSkill,
      'experienceYears': experienceYears,
      'location': location,
      'language': language,
      'bio': bio,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ArtisanProfile.fromJson(Map<String, dynamic> json) {
    return ArtisanProfile(
      photoSource: json['photoSource'] as String? ?? 'preset:lotus',
      traditionalSkill: json['traditionalSkill'] as String? ?? '',
      experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
      location: json['location'] as String? ?? '',
      language: json['language'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  String encode() => jsonEncode(toJson());

  static ArtisanProfile? decode(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    return ArtisanProfile.fromJson(decoded);
  }
}
