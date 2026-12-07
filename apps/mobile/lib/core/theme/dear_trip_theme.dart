import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract final class DearTripColors {
  static const canvas = Color(0xFFF7F9FF);
  static const paper = Color(0xFFFFFFFF);
  static const ink = Color(0xFF17243B);
  static const muted = Color(0xFF526079);
  static const cobalt = Color(0xFF304FDF);
  static const sky = Color(0xFFC9E5FF);
  static const mint = Color(0xFF9DE9CE);
  static const tangerine = Color(0xFFFF784A);
  static const line = Color(0xFFD8E1ED);
  static const wash = Color(0xFFEAF0FF);
}

abstract final class DearTripTheme {
  static const bodyFamily = 'IBM Plex Sans KR';

  static TextStyle _heading(double size, {double tracking = -.7}) => TextStyle(
    fontFamily: bodyFamily,
    color: DearTripColors.ink,
    fontWeight: FontWeight.w600,
    fontSize: size,
    letterSpacing: tracking,
    height: 1.22,
  );

  static TextStyle _body(double size, {bool semibold = false}) => TextStyle(
    fontFamily: bodyFamily,
    color: DearTripColors.ink,
    fontWeight: semibold ? FontWeight.w600 : FontWeight.w400,
    fontSize: size,
    letterSpacing: 0,
    height: semibold ? 1.35 : 1.5,
  );

  static final _type = TextTheme(
    displayLarge: _heading(56, tracking: -1.8),
    displayMedium: _heading(48, tracking: -1.4),
    displaySmall: _heading(40, tracking: -1),
    headlineLarge: _heading(34),
    headlineMedium: _heading(29),
    headlineSmall: _heading(24, tracking: -.45),
    titleLarge: _heading(22, tracking: -.35),
    titleMedium: _body(18, semibold: true),
    titleSmall: _body(15, semibold: true),
    bodyLarge: _body(17),
    bodyMedium: _body(15),
    bodySmall: _body(13),
    labelLarge: _body(16, semibold: true),
    labelMedium: _body(14, semibold: true),
    labelSmall: _body(12, semibold: true),
  );

  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: bodyFamily,
    scaffoldBackgroundColor: DearTripColors.canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: DearTripColors.cobalt,
      primary: DearTripColors.cobalt,
      onPrimary: DearTripColors.paper,
      secondary: DearTripColors.ink,
      secondaryContainer: DearTripColors.wash,
      onSecondaryContainer: DearTripColors.ink,
      surface: DearTripColors.paper,
      onSurface: DearTripColors.ink,
      onSurfaceVariant: DearTripColors.muted,
      outline: DearTripColors.muted,
      outlineVariant: DearTripColors.line,
      error: const Color(0xFFAB343B),
      primaryContainer: DearTripColors.wash,
      onPrimaryContainer: DearTripColors.cobalt,
    ),
    textTheme: _type,
    appBarTheme: AppBarTheme(
      backgroundColor: DearTripColors.canvas,
      foregroundColor: DearTripColors.ink,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: _type.titleMedium,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    dividerTheme: const DividerThemeData(
      color: DearTripColors.line,
      thickness: 1,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DearTripColors.cobalt,
        foregroundColor: DearTripColors.paper,
        minimumSize: const Size.fromHeight(56),
        textStyle: _type.labelLarge,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: DearTripColors.ink,
        minimumSize: const Size(48, 48),
        textStyle: _type.labelMedium,
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      dayStyle: _type.bodyMedium?.copyWith(height: 1.2),
      weekdayStyle: _type.labelSmall?.copyWith(color: DearTripColors.muted),
      dayForegroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? DearTripColors.paper : null,
      ),
      dayBackgroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected)
                ? DearTripColors.cobalt
                : null,
      ),
      todayForegroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected)
                ? DearTripColors.paper
                : DearTripColors.cobalt,
      ),
      todayBackgroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected)
                ? DearTripColors.cobalt
                : Colors.transparent,
      ),
      todayBorder: const BorderSide(color: DearTripColors.cobalt),
    ),
  );
}
