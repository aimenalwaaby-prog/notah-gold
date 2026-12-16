import 'package:flutter/material.dart';

class AppTheme {
  static const gold = Color(0xFFD4AF37);
  static const darkGold = Color(0xFF9C7624);
  static const cream = Color(0xFFFFF9EA);
  static const darkBackground = Color(0xFF171717);
  static const lightBackground = Color(0xFFF7F2E7);

  static ThemeData light() => _build(Brightness.light, lightBackground, const Color(0xFF29251D));
  static ThemeData dark() => _build(Brightness.dark, darkBackground, cream);

  static ThemeData _build(Brightness brightness, Color background, Color foreground) {
    final scheme = ColorScheme.fromSeed(
      seedColor: gold,
      brightness: brightness,
      surface: background,
      onSurface: foreground,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: 'sans',
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: brightness == Brightness.dark ? const Color(0xFF242424) : Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.dark ? const Color(0xFF242424) : Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
  }
}
