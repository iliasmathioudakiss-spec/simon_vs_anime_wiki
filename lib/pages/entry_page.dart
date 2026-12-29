import 'package:flutter/material.dart';

import '../data/wiki_repository.dart';
import '../models/wiki_entry.dart';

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
          if (entry.imageAsset != null) ...[
            ClipRRect(borderRadius: BorderRadius.circular(18), child: AspectRatio(aspectRatio: 3 / 4, child: Image.asset(entry.imageAsset!, fit: BoxFit.cover))),
            const SizedBox(height: 24),
          ],
          Text(entry.title, style: Theme.of(context).textTheme.headlineMedium),
          if (entry.aliases.isNotEmpty) ...[const SizedBox(height: 8), Text(entry.aliases.join(' • '), style: const TextStyle(color: Colors.white54))],
          const SizedBox(height: 24),
          Text(entry.summary, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          Text(entry.content, style: const TextStyle(height: 1.6, color: Color(0xffa99f98))),
          if (entry.faction != null) _InfoSection(title: 'Faction', values: [entry.faction!]),
          if (entry.abilities.isNotEmpty) _InfoSection(title: 'Δυνάμεις', values: entry.abilities),
          if (entry.items.isNotEmpty) _InfoSection(title: 'Αντικείμενα', values: entry.items),
          if (entry.events.isNotEmpty) _InfoSection(title: 'Σημαντικά γεγονότα', values: entry.events),
          if (entry.appearanceChapters.isNotEmpty) _InfoSection(title: 'Κεφάλαια εμφάνισης', values: [entry.appearanceChapters.join(', ')]),
          if (entry.spoiler != null) _InfoSection(title: 'Spoiler', values: [entry.spoiler!]),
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

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.values});
  final String title;
  final List<String> values;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 28),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: const Color(0xffff8c1a))),
          const SizedBox(height: 10),
          for (final value in values) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('• $value', style: const TextStyle(color: Color(0xfff1e9dd), height: 1.45))),
        ]),
      );
}
