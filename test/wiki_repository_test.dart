import 'package:flutter_test/flutter_test.dart';

import 'package:simon_vs_anime_wiki/data/wiki_repository.dart';
import 'package:simon_vs_anime_wiki/models/wiki_entry.dart';

void main() {
  final entries = [
    const WikiEntry(
      id: 'simon',
      category: 'characters',
      title: 'Moses Daddy Simon',
      summary: 'Leader of the city defenders.',
      aliases: ['Simon', 'Σίμον'],
      tags: ['central'],
      relatedEntryIds: ['simon-sword'],
    ),
    const WikiEntry(
      id: 'simon-sword',
      category: 'items',
      title: 'Σπαθί Simon',
      summary: 'Simon weapon.',
      relatedEntryIds: ['simon'],
    ),
    const WikiEntry(
      id: 'anime-team',
      category: 'factions',
      title: 'Δυνάμεις Anime',
      summary: 'The Anime faction.',
    ),
  ];

  final repository = WikiRepository(entries);

  test('finds an entry by its stable id', () {
    expect(repository.findById('simon')?.title, 'Moses Daddy Simon');
    expect(repository.findById('missing'), isNull);
  });

  test('filters entries by category', () {
    expect(repository.byCategory('characters'), hasLength(1));
    expect(repository.byCategory('items').single.id, 'simon-sword');
  });

  test('searches titles, aliases and tags', () {
    expect(repository.search('Σίμον').single.id, 'simon');
    expect(repository.search('central').single.id, 'simon');
    expect(repository.search('weapon').single.id, 'simon-sword');
  });

  test('resolves related entries and reverse links', () {
    final simon = repository.findById('simon')!;
    expect(repository.relatedTo(simon).single.id, 'simon-sword');
    expect(repository.linkedFrom('simon').single.id, 'simon-sword');
  });
}
