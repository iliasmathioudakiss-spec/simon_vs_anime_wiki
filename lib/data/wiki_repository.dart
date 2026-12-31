import '../models/wiki_entry.dart';

class WikiRepository {
  WikiRepository(List<WikiEntry> entries)
      : _entries = {
          for (final entry in entries) entry.id: entry,
        };

  final Map<String, WikiEntry> _entries;

  List<WikiEntry> get all => _entries.values.toList(growable: false);

  WikiEntry? findById(String id) => _entries[id];

  List<WikiEntry> byCategory(String category) {
    return all
        .where((entry) => entry.category == category)
        .toList(growable: false);
  }

  String _normalizeText(String text) {
    var normalized = text.trim().toLowerCase();
    const accentedCharacters = {
      'ά': 'α',
      'έ': 'ε',
      'ή': 'η',
      'ί': 'ι',
      'ϊ': 'ι',
      'ΐ': 'ι',
      'ό': 'ο',
      'ύ': 'υ',
      'ϋ': 'υ',
      'ΰ': 'υ',
      'ώ': 'ω',
    };
    accentedCharacters.forEach((accented, plain) {
      normalized = normalized.replaceAll(accented, plain);
    });
    return normalized;
  }

  List<WikiEntry> search(String query) {
    final normalizedQuery = _normalizeText(query);
    if (normalizedQuery.isEmpty) return all;

    return all.where((entry) {
      final searchableText = [
        entry.title,
        entry.summary,
        entry.content,
        ...entry.aliases,
        ...entry.tags,
      ].map(_normalizeText).join(' ');
      return searchableText.contains(normalizedQuery);
    }).toList(growable: false);
  }

  List<WikiEntry> relatedTo(WikiEntry entry) {
    return entry.relatedEntryIds
        .map(findById)
        .whereType<WikiEntry>()
        .toList(growable: false);
  }

  List<WikiEntry> linkedFrom(String entryId) {
    return all
        .where((entry) => entry.relatedEntryIds.contains(entryId))
        .toList(growable: false);
  }
}
