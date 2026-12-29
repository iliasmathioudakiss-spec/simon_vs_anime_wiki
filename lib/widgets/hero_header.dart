import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class HeroHeader extends StatelessWidget {
  const HeroHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 230,
      pinned: true,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      backgroundColor: const Color(0xff0b0a0a),
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final collapse = ((230 - constraints.maxHeight) / (230 - kToolbarHeight)).clamp(0.0, 1.0).toDouble();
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
                        gradient: LinearGradient(colors: [Color(0x33ff8c1a), Color(0xcc0b0a0a)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: titleTop,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'SIMON VS ANIME',
                    style: TextStyle(fontFamily: 'serif', fontSize: titleSize, fontWeight: FontWeight.w900, letterSpacing: 1.8, color: const Color(0xfff1e9dd), shadows: const [Shadow(color: Color(0xffff8c1a), blurRadius: 12)]),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
