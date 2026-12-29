import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  const BookCard({required this.title, required this.assetPath, this.onTap, super.key});

  final String title;
  final String assetPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset(assetPath, width: double.infinity, fit: BoxFit.cover))),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        ],
        ),
      ),
    );
  }
}
