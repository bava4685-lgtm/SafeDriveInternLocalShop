import 'package:flutter/material.dart';

class AppTheme {
  static const accent = Color(0xFFB4531F); // terracotta button color
  static const ink = Color(0xFF1F1F1D); // main text
  static const muted = Color(0xFF5F5D58); // light text
  static const line = Color(0xFFDCDAD4); // card borders
  static const edge = Color(0xFF8F8C85); // input borders
  static const tile = Color(0xFFE7E5E0); // grey photo boxes

  // Text styles used by several pages
  static const pageTitle =
      TextStyle(fontSize: 44, fontWeight: FontWeight.w700, height: 1.1);
  static const sectionTitle =
      TextStyle(fontSize: 28, fontWeight: FontWeight.w700);

  static ThemeData light() {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
    const buttonText = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: edge),
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        primary: accent,
        onPrimary: Colors.white,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
      dividerColor: line,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        foregroundColor: ink,
        shape: Border(bottom: BorderSide(color: line)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: accent, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        hintStyle: const TextStyle(color: muted),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          side: const BorderSide(color: ink),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink,
          textStyle: const TextStyle(fontSize: 16),
        ),
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    );
  }
}
