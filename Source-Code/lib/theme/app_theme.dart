import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const seed = Color(0xFF1565C0);
  static const white = Color(0xFFFFFFFF);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light).copyWith(
          surface: white,
          surfaceContainerLowest: white,
          surfaceContainerLow: const Color(0xFFF5F9FF),
          surfaceContainer: const Color(0xFFEDF4FC),
          surfaceContainerHigh: const Color(0xFFE6F0FA),
          surfaceContainerHighest: const Color(0xFFDFEBF8),
        ),
        scaffoldBackgroundColor: white,
        cardTheme: const CardThemeData(
          color: white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF11131B),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        ),
      );
}
