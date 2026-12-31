import 'package:flutter_test/flutter_test.dart';

import 'package:simon_vs_anime_wiki/data/wiki_repository.dart';
import 'package:simon_vs_anime_wiki/data/wiki_data_validator.dart';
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
    const WikiEntry(
      id: 'eftychis',
      category: 'characters',
      title: 'Ευτύχης',
      summary: 'Character from Adamades.',
    ),
  ];

  final repository = WikiRepository(entries);

  test('finds an entry by its stable id', () {
    expect(repository.findById('simon')?.title, 'Moses Daddy Simon');
    expect(repository.findById('missing'), isNull);
  });

  test('filters entries by category', () {
    expect(repository.byCategory('characters'), hasLength(2));
    expect(repository.byCategory('items').single.id, 'simon-sword');
  });

  test('searches titles, aliases and tags', () {
    expect(repository.search('Σίμον').single.id, 'simon');
    expect(repository.search('central').single.id, 'simon');
    expect(repository.search('weapon').single.id, 'simon-sword');
  });

  test('search ignores Greek accents', () {
    expect(repository.search('ευτυχης').single.id, 'eftychis');
  });

  test('resolves related entries and reverse links', () {
    final simon = repository.findById('simon')!;
    expect(repository.relatedTo(simon).single.id, 'simon-sword');
    expect(repository.linkedFrom('simon').single.id, 'simon-sword');
  });

  test('reports missing related entry ids', () {
    const invalidEntry = WikiEntry(
      id: 'broken',
      category: 'items',
      title: 'Broken item',
      summary: '',
      relatedEntryIds: ['does-not-exist'],
    );

    final errors = const WikiDataValidator().validate([invalidEntry]);
    expect(errors, contains('broken references missing entry: does-not-exist'));
  });

  test('reports duplicate ids and missing titles', () {
    const first = WikiEntry(
      id: 'duplicate',
      category: 'items',
      title: 'First',
      summary: '',
    );
    const second = WikiEntry(
      id: 'duplicate',
      category: 'items',
      title: '',
      summary: '',
    );

    final errors = const WikiDataValidator().validate([first, second]);
    expect(errors, contains('Duplicate entry id: duplicate'));
    expect(errors, contains('Entry duplicate has an empty title'));
  });
}
