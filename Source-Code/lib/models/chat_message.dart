import 'dart:convert';

/// Offline-persisted in-app message between artisans and learners about
/// lessons or mentorship.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderName,
    required this.senderRole,
    required this.topic,
    required this.body,
    required this.sentAt,
  });

  final String id;
  final String senderName;
  final String senderRole;
  final String topic;
  final String body;
  final DateTime sentAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderName': senderName,
      'senderRole': senderRole,
      'topic': topic,
      'body': body,
      'sentAt': sentAt.toIso8601String(),
    };
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] as String? ?? '',
      senderName: json['senderName'] as String? ?? '',
      senderRole: json['senderRole'] as String? ?? 'Learner',
      topic: json['topic'] as String? ?? 'Mentorship',
      body: json['body'] as String? ?? '',
      sentAt: DateTime.tryParse(json['sentAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  static String encodeList(List<ChatMessage> messages) {
    return jsonEncode(messages.map((m) => m.toJson()).toList());
  }

  static List<ChatMessage> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(ChatMessage.fromJson)
        .toList();
  }
}
