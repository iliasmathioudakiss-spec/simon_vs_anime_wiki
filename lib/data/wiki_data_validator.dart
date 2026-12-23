import '../models/wiki_entry.dart';

class WikiDataValidator {
  const WikiDataValidator();

  List<String> validate(Iterable<WikiEntry> entries) {
    final entryList = entries.toList(growable: false);
    final errors = <String>[];
    final ids = <String>{};

    for (final entry in entryList) {
      if (!ids.add(entry.id)) {
        errors.add('Duplicate entry id: ${entry.id}');
      }
      if (entry.id.trim().isEmpty) {
        errors.add('Entry has an empty id: ${entry.title}');
      }
      if (entry.title.trim().isEmpty) {
        errors.add('Entry ${entry.id} has an empty title');
      }
    }

    for (final entry in entryList) {
      for (final relatedId in entry.relatedEntryIds) {
        if (!ids.contains(relatedId)) {
          errors.add('${entry.id} references missing entry: $relatedId');
        }
      }
    }

    return errors;
  }
}
