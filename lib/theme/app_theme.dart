import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData light() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1E6BFF),
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    );
  }
}
