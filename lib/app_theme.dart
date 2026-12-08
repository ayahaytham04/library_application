import 'package:flutter/material.dart';

class AppTheme {
  static const bgDark = Color(0xFF141326);

  static const cardDark = Color(0xFF1F1E35);

  static const purple = Color(0xFF6C5CE7);

  static const purpleLight = Color(0xFF7C6CF0);

  static const bookColors = [
    Color(0xFF4CAF6A),

    Color(0xFFE09B3D),

    Color(0xFF4A8FE7),

    Color(0xFFC94A4A),
  ];

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bgDark,

      colorScheme: const ColorScheme.dark(primary: purple, secondary: purple),
    );
  }

  static InputDecoration inputStyle(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,

      prefixIcon: Icon(icon, color: purpleLight),

      filled: true,

      fillColor: cardDark,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: BorderSide.none,
      ),
    );
  }
}
