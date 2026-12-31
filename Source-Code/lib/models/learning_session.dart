import 'dart:convert';

/// Offline-persisted learning session request scheduled between a learner
/// and an artisan.
class LearningSession {
  const LearningSession({
    required this.id,
    required this.artisanName,
    required this.skillName,
    required this.dateLabel,
    required this.timeSlot,
    required this.createdAt,
    this.notes = '',
    this.status = 'Requested',
  });

  final String id;
  final String artisanName;
  final String skillName;
  final String dateLabel;
  final String timeSlot;
  final DateTime createdAt;
  final String notes;
  final String status;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'artisanName': artisanName,
      'skillName': skillName,
      'dateLabel': dateLabel,
      'timeSlot': timeSlot,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
      'status': status,
    };
  }

  factory LearningSession.fromJson(Map<String, dynamic> json) {
    return LearningSession(
      id: json['id'] as String? ?? '',
      artisanName: json['artisanName'] as String? ?? '',
      skillName: json['skillName'] as String? ?? '',
      dateLabel: json['dateLabel'] as String? ?? '',
      timeSlot: json['timeSlot'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      notes: json['notes'] as String? ?? '',
      status: json['status'] as String? ?? 'Requested',
    );
  }

  static String encodeList(List<LearningSession> sessions) {
    return jsonEncode(sessions.map((s) => s.toJson()).toList());
  }

  static List<LearningSession> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(LearningSession.fromJson)
        .toList();
  }
}
