/// Article entry inside the MarabuBridge Heritage Library.
class LibraryEntry {
  const LibraryEntry({
    required this.id,
    required this.title,
    required this.section,
    required this.region,
    required this.summary,
    required this.content,
  });

  final String id;
  final String title;
  final String section;
  final String region;
  final String summary;
  final String content;
}
