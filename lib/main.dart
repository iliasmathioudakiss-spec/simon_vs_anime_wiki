import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'data/wiki_catalog.dart';
import 'data/wiki_categories.dart';
import 'data/wiki_repository.dart';
import 'models/wiki_entry.dart';

void main() => runApp(const SimonVsAnimeWikiApp());

class SimonVsAnimeWikiApp extends StatelessWidget {
  const SimonVsAnimeWikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xffe85d04), brightness: Brightness.dark);
    return MaterialApp(
      title: 'Simon vs Anime Wiki',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark, colorScheme: scheme, scaffoldBackgroundColor: const Color(0xff0b0a0a), cardColor: const Color(0xff171313), dividerColor: const Color(0xff49302a), useMaterial3: true),
      home: FutureBuilder<WikiCatalog>(
        future: WikiCatalog.load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const _LoadingPage();
          if (snapshot.hasError) return _ErrorPage(error: snapshot.error.toString());
          return WikiHomePage(catalog: snapshot.data!);
        },
      ),
    );
  }
}

class WikiHomePage extends StatelessWidget {
  const WikiHomePage({required this.catalog, super.key});
  final WikiCatalog catalog;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 230,
            pinned: true,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            backgroundColor: const Color(0xff0b0a0a),
            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                final collapse = ((230 - constraints.maxHeight) / (230 - kToolbarHeight)).clamp(0.0, 1.0);
                final titleTop = ui.lerpDouble(98, 11, collapse)!;
                final titleSize = ui.lerpDouble(30, 18, collapse)!;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: const Color(0xff0b0a0a)),
                    Opacity(
                      opacity: 1 - collapse,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset('assets/images/home_background.png', fit: BoxFit.cover),
                          Container(color: const Color(0xff0b0a0a).withValues(alpha: .66)),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0x33ff8c1a), Color(0xcc0b0a0a)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: titleTop,
                      left: 0,
                      right: 0,
                      child: const Center(
                        child: Text(
                          'SIMON VS ANIME',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: titleSize,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.8,
                            color: Color(0xfff1e9dd),
                            shadows: [Shadow(color: Color(0xffff8c1a), blurRadius: 12)],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 16), child: Text('Το αρχείο ενός κόσμου που βασίζεται σε αληθινά γεγονότα… μπορεί και όχι.', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xffa99f98), height: 1.4)))),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Text('Τα βιβλία της σειράς', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 270,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                children: const [
                  _BookCard(title: 'Simon vs Anime', assetPath: 'assets/images/simon_vs_anime_cover.png'),
                  _BookCard(title: 'Mossesy', assetPath: 'assets/images/mossesy_cover.jpg'),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 12),
              child: Text('Εξερεύνησε το σύμπαν', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: wikiCategories.length,
              itemBuilder: (context, index) {
                final category = wikiCategories[index];
                return _CategoryCard(category: category, count: catalog.repository.byCategory(category.id).length, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(catalog: catalog, category: category))));
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class CategoryPage extends StatefulWidget {
  const CategoryPage({required this.catalog, required this.category, super.key});
  final WikiCatalog catalog;
  final WikiCategory category;

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final entries = widget.catalog.repository.search(query).where((entry) => entry.category == widget.category.id).toList(growable: false);
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.title)),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(16), child: TextField(decoration: InputDecoration(hintText: 'Αναζήτηση ${widget.category.title.toLowerCase()}...', prefixIcon: const Icon(Icons.search), filled: true, fillColor: const Color(0xff15131f), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)), onChanged: (value) => setState(() => query = value))),
          Expanded(child: entries.isEmpty ? const Center(child: Text('Δεν υπάρχουν καταχωρήσεις ακόμα.')) : ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: entries.length, itemBuilder: (context, index) => _EntryCard(entry: entries[index], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EntryPage(repository: widget.catalog.repository, entry: entries[index])))))),
        ],
      ),
    );
  }
}

class EntryPage extends StatelessWidget {
  const EntryPage({required this.repository, required this.entry, super.key});
  final WikiRepository repository;
  final WikiEntry entry;

  @override
  Widget build(BuildContext context) {
    final related = repository.relatedTo(entry);
    return Scaffold(
      appBar: AppBar(title: Text(entry.title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(entry.title, style: Theme.of(context).textTheme.headlineMedium),
          if (entry.aliases.isNotEmpty) ...[const SizedBox(height: 8), Text(entry.aliases.join(' • '), style: const TextStyle(color: Colors.white54))],
          const SizedBox(height: 24),
          Text(entry.summary, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          Text(entry.content, style: const TextStyle(height: 1.6, color: Color(0xffa99f98))),
          if (related.isNotEmpty) ...[
            const SizedBox(height: 32),
            Text('Συνδέσεις', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            for (final linked in related) ListTile(contentPadding: EdgeInsets.zero, title: Text(linked.title), subtitle: Text(linked.summary), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EntryPage(repository: repository, entry: linked)))),
          ],
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.count, required this.onTap});
  final WikiCategory category;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), leading: Icon(category.icon, size: 30, color: const Color(0xffff8c1a)), title: Text(category.title), subtitle: Text('${category.subtitle}\n$count καταχωρήσεις'), isThreeLine: true, trailing: const Icon(Icons.chevron_right), onTap: onTap));
}

class _BookCard extends StatelessWidget {
  const _BookCard({required this.title, required this.assetPath});

  final String title;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 155,
      margin: const EdgeInsets.only(right: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(assetPath, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        ],
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.entry, required this.onTap});
  final WikiEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 10), child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), title: Text(entry.title), subtitle: Text(entry.summary), trailing: const Icon(Icons.chevron_right), onTap: onTap));
}

class _LoadingPage extends StatelessWidget {
  const _LoadingPage();
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: CircularProgressIndicator()));
}

class _ErrorPage extends StatelessWidget {
  const _ErrorPage({required this.error});
  final String error;
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Text('Αδυναμία φόρτωσης wiki:\n$error'))));
}
