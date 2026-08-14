import 'package:flutter/material.dart';

/// Parti havası: koyu zemin, canlı vurgu renkleri, yumuşak köşeler.
class AppTheme {
  static const Color bg = Color(0xFF14121F);
  static const Color card = Color(0xFF1F1B2E);
  static const Color accent = Color(0xFFFF6B6B);
  static const Color accent2 = Color(0xFFFFD93D);
  static const Color good = Color(0xFF6BCB77);

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        secondary: accent2,
        surface: card,
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
