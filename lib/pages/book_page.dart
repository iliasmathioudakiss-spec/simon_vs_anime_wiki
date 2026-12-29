import 'package:flutter/material.dart';

import '../models/book.dart';

class BookPage extends StatelessWidget {
  const BookPage({required this.book, super.key});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final accent = book.id == 'mossesy' ? const Color(0xff42a5f5) : const Color(0xffff8c1a);
    final hasDetails = book.description.isNotEmpty || book.authors.isNotEmpty || book.status.isNotEmpty;
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(aspectRatio: 2 / 3, child: Image.asset(book.coverAsset, fit: BoxFit.cover)),
          ),
          const SizedBox(height: 24),
          Text(book.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: accent)),
          if (!hasDetails) ...[
            const SizedBox(height: 18),
            const Text('Περισσότερες πληροφορίες θα προστεθούν αργότερα.', style: TextStyle(color: Color(0xffa99f98), height: 1.5)),
          ] else ...[
            const SizedBox(height: 22),
            if (book.status.isNotEmpty) _InfoRow(label: 'Κατάσταση', value: book.status, accent: accent),
            if (book.authors.isNotEmpty) _InfoRow(label: 'Συγγραφείς', value: book.authors, accent: accent),
            if (book.description.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Περιγραφή', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Text(book.description, style: const TextStyle(color: Color(0xfff1e9dd), height: 1.65, fontSize: 16)),
            ] else ...[
              const SizedBox(height: 48),
              Center(child: Text('COMING SOON', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 3, color: accent, shadows: [Shadow(color: accent, blurRadius: 18)]))),
            ],
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, required this.accent});

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: RichText(text: TextSpan(style: DefaultTextStyle.of(context).style, children: [TextSpan(text: '$label: ', style: TextStyle(color: accent, fontWeight: FontWeight.w800)), TextSpan(text: value)])),
      );
}
