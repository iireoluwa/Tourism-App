import 'package:flutter/material.dart';

class AppTheme {
  static const _primaryBlue = Color(0xFF2F80ED);
  static const _secondaryTeal = Color(0xFF7DE0D6);

  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: _primaryBlue,
      secondary: _secondaryTeal,
      surface: Color(0xFF0F1115),
      onSurface: Color(0xFFECEEF4),
    ),
    scaffoldBackgroundColor: const Color(0xFF0B0C10),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Color(0xFFECEEF4),
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: const TextTheme(
      displaySmall: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, height: 1.15),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, height: 1.2),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.2),
      bodyLarge: TextStyle(fontSize: 16, height: 1.4),
      bodyMedium: TextStyle(fontSize: 14, height: 1.4),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF0F1115),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
  );

  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: _primaryBlue,
      secondary: _secondaryTeal,
      surface: Color(0xFFF6F7FB),
      onSurface: Color(0xFF111318),
    ),
    scaffoldBackgroundColor: const Color(0xFFFFFFFF),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Color(0xFF111318),
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: const TextTheme(
      displaySmall: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, height: 1.15),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, height: 1.2),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.2),
      bodyLarge: TextStyle(fontSize: 16, height: 1.4),
      bodyMedium: TextStyle(fontSize: 14, height: 1.4),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFFF6F7FB),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
  );
}
