import 'package:flutter/material.dart';
import '../data/wiki_catalog.dart';
import '../data/wiki_categories.dart';
import '../widgets/book_card.dart';
import '../widgets/category_card.dart';
import '../widgets/hero_header.dart';
import 'category_page.dart';

class WikiHomePage extends StatelessWidget {
  const WikiHomePage({required this.catalog, super.key});
  final WikiCatalog catalog;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: CustomScrollView(
          slivers: [
            const HeroHeader(),
            SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 16), child: Text('Το αρχείο ενός κόσμου που βασίζεται σε αληθινά γεγονότα… μπορεί και όχι.', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xffa99f98), height: 1.4)))),
            SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 12), child: Text('Τα βιβλία της σειράς', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)))),
            SliverToBoxAdapter(child: SizedBox(height: 270, child: ListView(padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal, children: const [BookCard(title: 'Simon vs Anime', assetPath: 'assets/images/simon_vs_anime_cover.png'), BookCard(title: 'Mossesy', assetPath: 'assets/images/mossesy_cover.jpg')]))),
            SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16, 28, 16, 12), child: Text('Εξερεύνησε το σύμπαν', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)))),
            SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 16), sliver: SliverList.builder(itemCount: wikiCategories.length, itemBuilder: (context, index) { final category = wikiCategories[index]; return CategoryCard(category: category, count: catalog.repository.byCategory(category.id).length, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(catalog: catalog, category: category)))); })),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      );
}
