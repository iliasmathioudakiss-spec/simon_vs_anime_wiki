import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/wiki_entry.dart';
import 'wiki_repository.dart';

class WikiDataLoader {
  const WikiDataLoader();

  Future<List<WikiEntry>> loadEntries() async {
    final rawJson = await rootBundle.loadString('assets/data/wiki_entries.json');
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final entries = decoded['entries'] as List<dynamic>? ?? const [];

    return entries
        .whereType<Map<String, dynamic>>()
        .map(WikiEntry.fromJson)
        .toList(growable: false);
  }

  Future<WikiRepository> loadRepository() async {
    return WikiRepository(await loadEntries());
  }
}
