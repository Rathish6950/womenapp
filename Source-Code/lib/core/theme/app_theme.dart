import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _plum = Color(0xFF6E3F58);
  static const _rose = Color(0xFFF8E9EE);
  static const _ink = Color(0xFF30272C);

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _plum,
      brightness: Brightness.light,
      surface: const Color(0xFFFFFBFA),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: ThemeData.light().textTheme.apply(
            bodyColor: _ink,
            displayColor: _ink,
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: _ink,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: _rose,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
