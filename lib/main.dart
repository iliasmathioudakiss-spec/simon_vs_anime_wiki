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
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xff1976d2), brightness: Brightness.dark);
    return MaterialApp(
      title: 'Simon vs Anime Wiki',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark, colorScheme: scheme, scaffoldBackgroundColor: const Color(0xff06101d), cardColor: const Color(0xff0d1b2d), useMaterial3: true),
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
            backgroundColor: const Color(0xff0a0910),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('SIMON VS ANIME'),
              background: Container(
                decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xff0d47a1), Color(0xff06101d)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
                child: const Center(child: FootballJersey(number: '27')),
              ),
            ),
          ),
          SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 16), child: Text('Το αρχείο ενός κόσμου που βασίζεται σε αληθινά γεγονότα… μπορεί και όχι.', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70, height: 1.4)))),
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
          Text(entry.content, style: const TextStyle(height: 1.6, color: Colors.white70)),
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
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), leading: Icon(category.icon, size: 30, color: const Color(0xff64b5f6)), title: Text(category.title), subtitle: Text('${category.subtitle}\n$count καταχωρήσεις'), isThreeLine: true, trailing: const Icon(Icons.chevron_right), onTap: onTap));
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

class FootballJersey extends StatelessWidget {
  const FootballJersey({required this.number, super.key});

  final String number;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(120, 110),
      painter: _FootballJerseyPainter(number: number),
    );
  }
}

class _FootballJerseyPainter extends CustomPainter {
  const _FootballJerseyPainter({required this.number});

  final String number;

  @override
  void paint(Canvas canvas, Size size) {
    final body = Path()
      ..moveTo(size.width * .30, size.height * .18)
      ..lineTo(size.width * .12, size.height * .34)
      ..lineTo(size.width * .22, size.height * .58)
      ..lineTo(size.width * .34, size.height * .48)
      ..lineTo(size.width * .34, size.height * .92)
      ..lineTo(size.width * .66, size.height * .92)
      ..lineTo(size.width * .66, size.height * .48)
      ..lineTo(size.width * .78, size.height * .58)
      ..lineTo(size.width * .88, size.height * .34)
      ..lineTo(size.width * .70, size.height * .18)
      ..quadraticBezierTo(size.width * .50, size.height * .28, size.width * .30, size.height * .18)
      ..close();

    canvas.drawShadow(body, Colors.black, 8, true);
    canvas.drawPath(body, Paint()..color = const Color(0xff1976d2));
    canvas.drawPath(body, Paint()..color = const Color(0xff90caf9)..style = PaintingStyle.stroke..strokeWidth = 3);

    final textPainter = TextPainter(
      text: TextSpan(text: number, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, Offset((size.width - textPainter.width) / 2, size.height * .45));
  }

  @override
  bool shouldRepaint(covariant _FootballJerseyPainter oldDelegate) => oldDelegate.number != number;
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
