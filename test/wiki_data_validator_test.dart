import 'package:flutter_test/flutter_test.dart';

import 'package:simon_vs_anime_wiki/data/wiki_data_validator.dart';
import 'package:simon_vs_anime_wiki/models/wiki_entry.dart';

void main() {
  test('accepts a valid entry set', () {
    const entries = [
      WikiEntry(
        id: 'hero',
        category: 'characters',
        title: 'Hero',
        summary: '',
        relatedEntryIds: ['sword'],
      ),
      WikiEntry(
        id: 'sword',
        category: 'items',
        title: 'Sword',
        summary: '',
      ),
    ];

    expect(const WikiDataValidator().validate(entries), isEmpty);
  });
}
