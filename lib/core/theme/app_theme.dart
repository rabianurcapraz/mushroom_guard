import 'package:flutter/material.dart';

class AppTheme {
  // 'static' kelimesi sayesinde AppTheme.light() diye çağırabilirsin
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.green,
      scaffoldBackgroundColor: const Color(0xFFF6F7F9),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // En sade CardTheme (Hata riskini sıfırlar)
      cardTheme: const CardThemeData(
        elevation: 4,
        color: Colors.white,
        margin: EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }
}