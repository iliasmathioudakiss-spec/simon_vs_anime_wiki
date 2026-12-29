import 'package:flutter/material.dart';

import '../data/wiki_categories.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({required this.category, required this.count, required this.onTap, super.key});

  final WikiCategory category;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          leading: Icon(category.icon, size: 30, color: const Color(0xffff8c1a)),
          title: Text(category.title),
          subtitle: Text('${category.subtitle}\n$count καταχωρήσεις'),
          isThreeLine: true,
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );
}
