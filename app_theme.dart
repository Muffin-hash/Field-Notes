import 'package:flutter/material.dart';

class AppTheme {
  static const ink = Color(0xFF172233);
  static const muted = Color(0xFF667085);
  static const primary = Color(0xFF176B87);
  static const accent = Color(0xFFF1B24A);
  static const canvas = Color(0xFFF6F8FA);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.light),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: ink),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ink),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink),
          bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: ink),
          bodySmall: TextStyle(fontSize: 12, height: 1.35, color: muted),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      );
}
