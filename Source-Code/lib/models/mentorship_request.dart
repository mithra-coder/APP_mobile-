import 'dart:convert';

/// Offline-persisted mentorship request sent by a learner to an artisan.
class MentorshipRequest {
  const MentorshipRequest({
    required this.id,
    required this.artisanName,
    required this.categoryName,
    required this.preferredSkill,
    required this.learningInterest,
    required this.createdAt,
    this.status = 'Pending',
  });

  final String id;
  final String artisanName;
  final String categoryName;
  final String preferredSkill;
  final String learningInterest;
  final DateTime createdAt;
  final String status;

  MentorshipRequest copyWith({String? status}) {
    return MentorshipRequest(
      id: id,
      artisanName: artisanName,
      categoryName: categoryName,
      preferredSkill: preferredSkill,
      learningInterest: learningInterest,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'artisanName': artisanName,
      'categoryName': categoryName,
      'preferredSkill': preferredSkill,
      'learningInterest': learningInterest,
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }

  factory MentorshipRequest.fromJson(Map<String, dynamic> json) {
    return MentorshipRequest(
      id: json['id'] as String? ?? '',
      artisanName: json['artisanName'] as String? ?? '',
      categoryName: json['categoryName'] as String? ?? '',
      preferredSkill: json['preferredSkill'] as String? ?? '',
      learningInterest: json['learningInterest'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      status: json['status'] as String? ?? 'Pending',
    );
  }

  static String encodeList(List<MentorshipRequest> requests) {
    return jsonEncode(requests.map((r) => r.toJson()).toList());
  }

  static List<MentorshipRequest> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(MentorshipRequest.fromJson)
        .toList();
  }
}
