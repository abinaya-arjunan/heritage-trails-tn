import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // YOU: pick 3 colors (maroon, gold, cream) using Color(0xFFxxxxxx)
  static const Color maroon = Color(0xFF7B1E2B);
static const Color gold = Color(0xFFD4A017);
static const Color cream = Color(0xFFFFF8E7);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: maroon),
      scaffoldBackgroundColor: cream,
      // YOU: add textTheme using GoogleFonts.cinzel() for headlineLarge
      // Hint: TextTheme(headlineLarge: GoogleFonts.cinzel(fontSize: 28, ...))
    );
  }
}