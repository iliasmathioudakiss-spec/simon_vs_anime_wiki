class WikiEntry {
  const WikiEntry({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    this.aliases = const [],
    this.tags = const [],
    this.content = '',
    this.relatedEntryIds = const [],
  });

  final String id;
  final String category;
  final String title;
  final String summary;
  final List<String> aliases;
  final List<String> tags;
  final String content;
  final List<String> relatedEntryIds;

  factory WikiEntry.fromJson(Map<String, dynamic> json) {
    return WikiEntry(
      id: json['id'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String? ?? '',
      aliases: _strings(json['aliases']),
      tags: _strings(json['tags']),
      content: json['content'] as String? ?? '',
      relatedEntryIds: _strings(json['relatedEntryIds']),
    );
  }

  static List<String> _strings(dynamic value) {
    if (value is! List) return const [];
    return value.whereType<String>().toList(growable: false);
  }
}
