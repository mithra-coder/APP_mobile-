import 'dart:convert';

class BridgeItem {
  const BridgeItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'summary': summary,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BridgeItem.fromJson(Map<String, dynamic> json) {
    return BridgeItem(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  static String encodeList(List<BridgeItem> items) {
    return jsonEncode(items.map((item) => item.toJson()).toList());
  }

  static List<BridgeItem> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(BridgeItem.fromJson)
        .toList();
  }
}
