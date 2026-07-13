import 'package:flutter/material.dart';

/// ثيم موحّد للتطبيق: أبيض · أسود · أحمر/ماروني.
class AppTheme {
  static const Color pearlSnow = Color(0xFFFFFFFF);
  static const Color pearlGradientEnd = Color(0xFFF7F2F2);
  static const Color brandMaroon = Color(0xFF7A1212);
  static const Color brandRed = Color(0xFFB91C1C);
  static const Color pearlElectricBlue = brandMaroon;
  static const Color pearlSlate = Color(0xFF0A0A0A);
  static const Color pearlShadowIndigo = Color(0xFF3D0808);
  static const Color pearlOutline = Color(0xFFE8E4E4);
  static const Color pearlBlue50 = Color(0xFFFFF5F5);
  static const Color pearlBlue700 = Color(0xFF5C0E0E);
  static const Color pearlSurfaceMuted = Color(0xFFF5F5F5);

  static Color pearlShadowSoft() =>
      pearlShadowIndigo.withValues(alpha: 0.08);

  static ThemeData pearlDrive() {
    final scheme = ColorScheme(
      brightness: Brightness.light,
      primary: brandMaroon,
      onPrimary: Colors.white,
      secondary: brandRed,
      onSecondary: Colors.white,
      error: brandRed,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: pearlSlate,
      surfaceContainerHighest: pearlSurfaceMuted,
      onSurfaceVariant: const Color(0xFF404040),
      outline: pearlOutline,
      outlineVariant: const Color(0xFFD4D4D4),
      shadow: pearlShadowIndigo.withValues(alpha: 0.14),
      scrim: Colors.black54,
      inverseSurface: pearlSlate,
      onInverseSurface: pearlSnow,
      inversePrimary: brandRed,
      surfaceTint: Colors.transparent,
      primaryContainer: pearlBlue50,
      onPrimaryContainer: pearlBlue700,
    );

    final base = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      fontFamily: 'Cairo',
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: pearlSnow,
      cardTheme: CardThemeData(
        color: Colors.white.withValues(alpha: 0.96),
        elevation: 2,
        shadowColor: pearlShadowIndigo.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: pearlOutline.withValues(alpha: 0.8)),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarThemeData(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        backgroundColor: pearlSnow.withValues(alpha: 0.95),
        foregroundColor: pearlSlate,
        centerTitle: true,
        iconTheme: const IconThemeData(color: pearlSlate),
        titleTextStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w800,
          fontSize: 18,
          color: pearlSlate,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: pearlOutline.withValues(alpha: 0.95),
        thickness: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: pearlBlue50,
        selectedColor: brandMaroon.withValues(alpha: 0.14),
        disabledColor: pearlSurfaceMuted,
        labelStyle: const TextStyle(
          fontFamily: 'Cairo',
          color: pearlSlate,
          fontSize: 13,
        ),
        secondaryLabelStyle: const TextStyle(
          fontFamily: 'Cairo',
          color: pearlBlue700,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        side: BorderSide(color: pearlOutline.withValues(alpha: 0.9)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        hintStyle: TextStyle(
          fontFamily: 'Cairo',
          color: pearlSlate.withValues(alpha: 0.42),
        ),
        labelStyle: const TextStyle(fontFamily: 'Cairo', color: pearlSlate),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: pearlOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: pearlOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: brandMaroon, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: brandMaroon,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: pearlShadowIndigo.withValues(alpha: 0.22),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 25),
          textStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: brandMaroon,
          side: const BorderSide(color: pearlOutline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: brandMaroon,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: brandMaroon,
        foregroundColor: Colors.white,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: brandMaroon,
      ),
      iconTheme: const IconThemeData(color: pearlSlate),
      textTheme: base.textTheme.apply(
        fontFamily: 'Cairo',
        bodyColor: pearlSlate,
        displayColor: pearlSlate,
      ),
      splashColor: brandMaroon.withValues(alpha: 0.12),
      highlightColor: brandMaroon.withValues(alpha: 0.06),
    );
  }
}
