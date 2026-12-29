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
    this.imageAsset,
    this.faction,
    this.abilities = const [],
    this.items = const [],
    this.events = const [],
    this.appearanceChapters = const [],
    this.spoiler,
  });

  final String id;
  final String category;
  final String title;
  final String summary;
  final List<String> aliases;
  final List<String> tags;
  final String content;
  final List<String> relatedEntryIds;
  final String? imageAsset;
  final String? faction;
  final List<String> abilities;
  final List<String> items;
  final List<String> events;
  final List<String> appearanceChapters;
  final String? spoiler;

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
      imageAsset: json['imageAsset'] as String?,
      faction: json['faction'] as String?,
      abilities: _strings(json['abilities']),
      items: _strings(json['items']),
      events: _strings(json['events']),
      appearanceChapters: _strings(json['appearanceChapters']),
      spoiler: json['spoiler'] as String?,
    );
  }

  static List<String> _strings(dynamic value) {
    if (value is! List) return const [];
    return value.whereType<String>().toList(growable: false);
  }
}
