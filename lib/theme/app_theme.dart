import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xffe85d04), brightness: Brightness.dark);
    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xff0b0a0a),
      cardColor: const Color(0xff171313),
      dividerColor: const Color(0xff49302a),
      useMaterial3: true,
    );
  }
}
