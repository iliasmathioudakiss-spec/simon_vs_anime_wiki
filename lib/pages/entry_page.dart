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
    return Scaffold(appBar: AppBar(title: Text(entry.title)), body: ListView(padding: const EdgeInsets.all(20), children: [Text(entry.title, style: Theme.of(context).textTheme.headlineMedium), if (entry.aliases.isNotEmpty) ...[const SizedBox(height: 8), Text(entry.aliases.join(' • '), style: const TextStyle(color: Colors.white54))], const SizedBox(height: 24), Text(entry.summary, style: Theme.of(context).textTheme.titleMedium), const SizedBox(height: 24), Text(entry.content, style: const TextStyle(height: 1.6, color: Color(0xffa99f98))), if (related.isNotEmpty) ...[const SizedBox(height: 32), Text('Συνδέσεις', style: Theme.of(context).textTheme.titleLarge), const SizedBox(height: 8), for (final linked in related) ListTile(contentPadding: EdgeInsets.zero, title: Text(linked.title), subtitle: Text(linked.summary), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EntryPage(repository: repository, entry: linked))))]]));
  }
}
