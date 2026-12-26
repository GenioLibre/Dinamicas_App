import 'package:flutter/material.dart';

/// Mesa de lotería: fondo azul, cartas blancas y fichas rojas.
abstract final class AppColors {
  static const table = Color(0xFF17479E);
  static const tableDeep = Color(0xFF0E2F6E);
  static const chip = Color(0xFFC8202F);
  static const chipDeep = Color(0xFF8E1220);
  static const ink = Color(0xFF10203F);
  static const sky = Color(0xFFD3E4FA);
  static const win = Color(0xFFFFC62E);
}

const displayFont = 'AlfaSlabOne';

ThemeData buildTheme() {
  final rounded = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
  const buttonText = TextStyle(
    fontFamily: 'AlegreyaSans',
    fontSize: 20,
    fontWeight: FontWeight.w800,
  );
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'AlegreyaSans',
    colorScheme: const ColorScheme.light(
      primary: AppColors.chip,
      onPrimary: Colors.white,
      secondary: AppColors.table,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.ink,
    ),
    scaffoldBackgroundColor: AppColors.table,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.table,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: displayFont,
        fontSize: 20,
        color: Colors.white,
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
        foregroundColor: AppColors.table,
        shape: rounded,
        textStyle: buttonText.copyWith(fontSize: 18),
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
        fontFamily: 'AlegreyaSans',
        fontSize: 19,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
    ),
  );
}
