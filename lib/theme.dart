import 'package:flutter/material.dart';

/// Púrpura y oro sobre fondo blanco, en toda la app.
/// Sobre oro y lila el texto va en [onGold]; el oro no sirve para texto sobre blanco.
abstract final class AppColors {
  static const purple = Color(0xFF5A2A82);
  static const purpleDeep = Color(0xFF3A1659);
  static const purpleLight = Color(0xFF9A68C4);
  static const gold = Color(0xFFF4B942);
  static const lilac = Color(0xFFD9C2EE);
  static const onGold = Color(0xFF2A1638);
  static const surface = Color(0xFFF5F1F8);
  static const ink = Color(0xFF24172F);
  static const inkSoft = Color(0xFF6A5E75);
}

const displayFont = 'BricolageDisplay';

ThemeData buildTheme() {
  final rounded = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  );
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
      primary: AppColors.purple,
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
        color: AppColors.purple,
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
