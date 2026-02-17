import 'package:flutter/material.dart';

/// AppTheme
/// Central place for all theme-related configuration
class AppTheme {
  AppTheme._(); // Private constructor to prevent instantiation

  /* --------------------------------------------------------------------------
   * Colors
   * -------------------------------------------------------------------------- */

  static const Color primaryTeal = Color(0xFF5F9EA0);
  static const Color lightPastelGreen = Color(0xFFE6F4F1);
  static const Color softCoral = Color(0xFFFF8B8B);
  static const Color backgroundGrey = Color(0xFFF9FAFB);
  static const Color primaryText = Color(0xFF1F2933);
  static const Color secondaryText = Color(0xFF6B7280);

  /* --------------------------------------------------------------------------
   * Theme
   * -------------------------------------------------------------------------- */

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundGrey,

      /* -------------------- Color Scheme -------------------- */
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryTeal,
        primary: primaryTeal,
        secondary: lightPastelGreen,
        background: backgroundGrey,
        surface: Colors.white,
        error: softCoral,
      ),

      /* -------------------- Typography -------------------- */
      textTheme: _textTheme,

      /* -------------------- App Bar -------------------- */
      appBarTheme: _appBarTheme,

      /* -------------------- Input Fields -------------------- */
      inputDecorationTheme: _inputDecorationTheme,

      /* -------------------- Buttons -------------------- */
      elevatedButtonTheme: _elevatedButtonTheme,

      /* -------------------- Cards -------------------- */
      cardTheme: _cardTheme,

      /* -------------------- Floating Action Button -------------------- */
      floatingActionButtonTheme: _floatingActionButtonTheme,
    );
  }

  /* --------------------------------------------------------------------------
   * Sub-Themes
   * -------------------------------------------------------------------------- */

  static const TextTheme _textTheme = TextTheme(
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: primaryText,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: primaryText,
    ),
    bodySmall: TextStyle(
      fontSize: 14,
      color: secondaryText,
    ),
  );

  static const AppBarTheme _appBarTheme = AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: primaryText),
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: primaryText,
    ),
  );

  static final InputDecorationTheme _inputDecorationTheme =
      InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 16,
    ),
    hintStyle: const TextStyle(color: secondaryText),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade200),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(
        color: primaryTeal,
        width: 2,
      ),
    ),
  );

  static final ElevatedButtonThemeData _elevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryTeal,
      foregroundColor: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 32,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static final CardThemeData _cardTheme = CardThemeData(
    color: Colors.white,
    elevation: 2,
    shadowColor: Colors.black12,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );

  static const FloatingActionButtonThemeData
      _floatingActionButtonTheme =
      FloatingActionButtonThemeData(
    backgroundColor: primaryTeal,
    foregroundColor: Colors.white,
    shape: CircleBorder(),
  );
}
