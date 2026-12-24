import 'package:flutter/material.dart';

class AppTheme {
  // Light colors
  static const accent = Color(0xFFB4531F); // terracotta button color
  static const ink = Color(0xFF1F1F1D); // main text
  static const muted = Color(0xFF5F5D58); // light text
  static const line = Color(0xFFDCDAD4); // card borders
  static const edge = Color(0xFF8F8C85); // input borders
  static const tile = Color(0xFFE7E5E0); // grey photo boxes

  // Dark mode colors
  static const darkBg = Color(0xFF161615);
  static const darkInk = Color(0xFFEDEBE6);
  static const darkMuted = Color(0xFFB7B4AD);
  static const darkLine = Color(0xFF3A3936);
  static const darkEdge = Color(0xFF8A8780);
  static const darkTile = Color(0xFF2A2927);
  static const darkAccent = Color(0xFFE08A5C); // lighter, easy to see on dark

  // Text styles used by several pages
  static const pageTitle =
      TextStyle(fontSize: 44, fontWeight: FontWeight.w700, height: 1.1);
  static const sectionTitle =
      TextStyle(fontSize: 28, fontWeight: FontWeight.w700);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? darkBg : Colors.white;
    final inkC = isDark ? darkInk : ink;
    final mutedC = isDark ? darkMuted : muted;
    final lineC = isDark ? darkLine : line;
    final edgeC = isDark ? darkEdge : edge;
    final focusC = isDark ? darkAccent : accent;

    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
    const buttonText = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: edgeC),
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: brightness,
        primary: accent,
        onPrimary: Colors.white,
        surface: bg,
      ),
      scaffoldBackgroundColor: bg,
      dividerColor: lineC,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        foregroundColor: inkC,
        shape: Border(bottom: BorderSide(color: lineC)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: focusC, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        hintStyle: TextStyle(color: mutedC),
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
          foregroundColor: inkC,
          side: BorderSide(color: inkC),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: shape,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: inkC,
          textStyle: const TextStyle(fontSize: 16),
        ),
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: inkC, displayColor: inkC),
    );
  }
}

/// Colors that change with light or dark mode. Use them as context.lineColor etc.
extension AppColors on BuildContext {
  bool get _isDark => Theme.of(this).brightness == Brightness.dark;
  Color get inkColor => _isDark ? AppTheme.darkInk : AppTheme.ink;
  Color get mutedColor => _isDark ? AppTheme.darkMuted : AppTheme.muted;
  Color get lineColor => _isDark ? AppTheme.darkLine : AppTheme.line;
  Color get tileColor => _isDark ? AppTheme.darkTile : AppTheme.tile;
}
