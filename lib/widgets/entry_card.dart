import 'package:flutter/material.dart';

import '../models/wiki_entry.dart';

class EntryCard extends StatelessWidget {
  const EntryCard({required this.entry, required this.onTap, this.showSummary = true, super.key});

  final WikiEntry entry;
  final VoidCallback onTap;
  final bool showSummary;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), title: Text(entry.title), subtitle: showSummary ? Text(entry.summary) : null, trailing: const Icon(Icons.chevron_right), onTap: onTap),
      );
}
