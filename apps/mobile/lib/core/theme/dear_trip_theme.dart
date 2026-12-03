import 'package:flutter/material.dart';

abstract final class DearTripColors {
  static const parchment = Color(0xFFF7F1E5);
  static const paper = Color(0xFFFFF9EC);
  static const ink = Color(0xFF392F29);
  static const rust = Color(0xFF974A3D);
  static const sage = Color(0xFF577568);
  static const line = Color(0xFFD8CBB7);
}

abstract final class DearTripTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: DearTripColors.parchment,
    colorScheme: ColorScheme.fromSeed(
      seedColor: DearTripColors.rust,
      surface: DearTripColors.paper,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: DearTripColors.ink,
        fontFamily: 'serif',
        fontSize: 36,
      ),
      bodyLarge: TextStyle(color: DearTripColors.ink, fontSize: 16),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DearTripColors.rust,
        foregroundColor: DearTripColors.paper,
        minimumSize: const Size.fromHeight(48),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: DearTripColors.parchment,
      foregroundColor: DearTripColors.ink,
    ),
  );
}
