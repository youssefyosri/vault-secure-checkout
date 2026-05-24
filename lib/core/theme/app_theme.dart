import 'package:flutter/material.dart';

class AppTheme {
  static const Color _midnightNavy = Color(0xFF0A1128);
  static const Color _surfaceNavy = Color(0xFF16203B);
  static const Color _goldAccent = Color(0xFFD4AF37);
  static const Color _pureWhite = Color(0xFFFFFFFF);
  static const Color _subtleGrey = Color(0xFF8B95A6);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _midnightNavy,
      colorScheme: const ColorScheme.dark(
        primary: _goldAccent,
        surface: _surfaceNavy,
        onSurface: _pureWhite,
        secondary: _goldAccent,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: _pureWhite,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 2.0,
        ),
        iconTheme: IconThemeData(color: _pureWhite),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _goldAccent,
          foregroundColor: _midnightNavy,
          elevation: 8,
          shadowColor: _goldAccent.withValues(alpha: 0.3),
          minimumSize: const Size.fromHeight(60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceNavy,
        hintStyle: const TextStyle(color: _subtleGrey),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _goldAccent, width: 1.5),
        ),
      ),
    );
  }
}