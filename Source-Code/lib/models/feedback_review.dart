import 'dart:convert';

/// Rating and feedback submitted by a learner for an artisan, mentorship
/// session, or learning experience.
class FeedbackReview {
  const FeedbackReview({
    required this.id,
    required this.targetType,
    required this.targetName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String targetType;
  final String targetName;
  final int rating;
  final String comment;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'targetType': targetType,
      'targetName': targetName,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory FeedbackReview.fromJson(Map<String, dynamic> json) {
    return FeedbackReview(
      id: json['id'] as String? ?? '',
      targetType: json['targetType'] as String? ?? 'Artisan',
      targetName: json['targetName'] as String? ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 5,
      comment: json['comment'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  static String encodeList(List<FeedbackReview> reviews) {
    return jsonEncode(reviews.map((r) => r.toJson()).toList());
  }

  static List<FeedbackReview> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(FeedbackReview.fromJson)
        .toList();
  }
}
