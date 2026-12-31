import 'package:flutter/material.dart';
import '../data/wiki_catalog.dart';
import '../data/wiki_categories.dart';
import '../widgets/entry_card.dart';
import 'entry_page.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage(
      {required this.catalog, required this.category, super.key});
  final WikiCatalog catalog;
  final WikiCategory category;
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String query = '';

  String _normalizedTitle(String title) {
    var normalized = title.toLowerCase();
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

  @override
  Widget build(BuildContext context) {
    final entries = widget.catalog.repository
        .search(query)
        .where((entry) => entry.category == widget.category.id)
        .toList(growable: false);

    if (widget.category.id == 'characters') {
      entries.sort((a, b) =>
          _normalizedTitle(a.title).compareTo(_normalizedTitle(b.title)));
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: widget.category.id == 'characters'
                    ? 'Αναζήτηση χαρακτήρα...'
                    : 'Αναζήτηση ${widget.category.title.toLowerCase()}...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xff171313),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => query = value),
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? const Center(child: Text('Δεν υπάρχουν καταχωρήσεις ακόμα.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: entries.length,
                    itemBuilder: (context, index) => EntryCard(
                      entry: entries[index],
                      showSummary: widget.category.id != 'characters',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EntryPage(
                            repository: widget.catalog.repository,
                            entry: entries[index],
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
