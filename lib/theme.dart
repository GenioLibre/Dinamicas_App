import 'package:flutter/material.dart';

/// Fondo blanco, tinta oscura y un color fuerte por juego.
abstract final class AppColors {
  static const surface = Color(0xFFEFF2F7);
  static const charades = Color(0xFF0B7568);
  static const chip = Color(0xFFC8202F);
  static const chipDeep = Color(0xFF8E1220);
  static const ink = Color(0xFF141B2D);
  static const inkSoft = Color(0xFF566079);
  static const win = Color(0xFFFFC62E);
}

const displayFont = 'BricolageDisplay';

ThemeData buildTheme() {
  final rounded = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
  const buttonText = TextStyle(
    fontFamily: 'Bricolage',
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Bricolage',
    textTheme: const TextTheme(bodyMedium: TextStyle(letterSpacing: 0)),
    colorScheme: const ColorScheme.light(
      primary: AppColors.chip,
      onPrimary: Colors.white,
      secondary: AppColors.ink,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.ink,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: displayFont,
        fontSize: 22,
        color: AppColors.ink,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 52),
        shape: rounded,
        textStyle: buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(64, 48),
        foregroundColor: AppColors.ink,
        shape: rounded,
        textStyle: buttonText.copyWith(fontSize: 16),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      titleTextStyle: const TextStyle(
        fontFamily: displayFont,
        fontSize: 30,
        color: AppColors.chip,
      ),
      contentTextStyle: const TextStyle(
        fontFamily: 'Bricolage',
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
    ),
  );
}
