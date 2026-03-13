import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get neonTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF140D26),
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00EDFF),
        secondary: Color(0xFFA500FF),
      ),
    );
  }
}
