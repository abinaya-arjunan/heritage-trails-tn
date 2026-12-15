import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color maroon = Color(0xFF7B1E2B);
  static const Color gold = Color(0xFFD4A017);
  static const Color cream = Color(0xFFFFF8E7);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: maroon),
      scaffoldBackgroundColor: cream,
      textTheme: GoogleFonts.latoTextTheme().copyWith(
        headlineSmall: GoogleFonts.cinzel(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: maroon,
        ),
        titleLarge: GoogleFonts.cinzel(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: maroon,
        ),
      ),
      appBarTheme: AppBarTheme(
  backgroundColor: Colors.transparent,
  elevation: 0,
  scrolledUnderElevation: 0,
  centerTitle: true,
  iconTheme: const IconThemeData(color: maroon),
  titleTextStyle: GoogleFonts.cinzel(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: maroon,
    letterSpacing: 1.2,
  ),
),
    );
  }
}