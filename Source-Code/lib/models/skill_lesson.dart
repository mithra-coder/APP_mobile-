import 'dart:convert';

/// Traditional skill lesson uploaded by an artisan with title, description,
/// optional image URL, and optional video link.
class SkillLesson {
  const SkillLesson({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.authorName,
    required this.createdAt,
    this.imageUrl = '',
    this.videoUrl = '',
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final String authorName;
  final DateTime createdAt;
  final String imageUrl;
  final String videoUrl;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'description': description,
      'authorName': authorName,
      'createdAt': createdAt.toIso8601String(),
      'imageUrl': imageUrl,
      'videoUrl': videoUrl,
    };
  }

  factory SkillLesson.fromJson(Map<String, dynamic> json) {
    return SkillLesson(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      authorName: json['authorName'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      imageUrl: json['imageUrl'] as String? ?? '',
      videoUrl: json['videoUrl'] as String? ?? '',
    );
  }

  static String encodeList(List<SkillLesson> lessons) {
    return jsonEncode(lessons.map((l) => l.toJson()).toList());
  }

  static List<SkillLesson> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SkillLesson.fromJson)
        .toList();
  }
}
