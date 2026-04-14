import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppTheme — Luxury dark theme for Celebra Wedding & Event Booking
/// Color story: Deep darkness → Royal gold accents → Velvet purple highlights
/// ─────────────────────────────────────────────────────────────────────────────

class AppTheme {
  // ── Core palette ────────────────────────────────────────────────────────────
  static const Color gold        = Color(0xFFD4AF37);
  static const Color goldLight   = Color(0xFFF0D060);
  static const Color goldDark    = Color(0xFFC9A227);
  static const Color goldPale    = Color(0xFFFFF8DC);

  static const Color purple      = Color(0xFF4A2C6E);
  static const Color purpleLight = Color(0xFF7B4FA6);
  static const Color purplePale  = Color(0xFFF3EBF9);

  static const Color rose        = Color(0xFFC2185B);
  static const Color roseLight   = Color(0xFFF48FB1);
  static const Color rosePale    = Color(0xFFFCE4EC);

  // Background layers — dark is intentional for luxury feel
  static const Color darkBase    = Color(0xFF0A0A0F);
  static const Color darkLayer2  = Color(0xFF12121C);
  static const Color darkLayer3  = Color(0xFF1A1A2E);

  // Glass/transparency colors
  static const Color glass       = Color(0x0FFFFFFF); // 6% white
  static const Color glass2      = Color(0x1EFFFFFF); // 12% white
  static const Color border      = Color(0x40D4AF37); // 25% gold
  static const Color borderBold  = Color(0x80D4AF37); // 50% gold

  // Text
  static const Color textPrimary = Color(0xD9FFFFFF); // 85% white
  static const Color textMuted   = Color(0x73FFFFFF); // 45% white
  static const Color textGold    = Color(0xE6D4AF37); // 90% gold

  // Category gradient pairs [startColor, endColor]
  static const List<Color> weddingGrad    = [Color(0xFF2C1654), Color(0xFF9C27B0)];
  static const List<Color> birthdayGrad   = [Color(0xFF831843), Color(0xFFE91E63)];
  static const List<Color> babyGrad       = [Color(0xFF0F4C81), Color(0xFF42A5F5)];
  static const List<Color> traditionalGrad= [Color(0xFF3E1F00), Color(0xFFD4AF37)];
  static const List<Color> corporateGrad  = [Color(0xFF0D2137), Color(0xFF1A5C8A)];

  // ── Theme ───────────────────────────────────────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBase,
      colorScheme: const ColorScheme.dark(
        primary: gold,
        secondary: purpleLight,
        tertiary: rose,
        surface: darkLayer2,
        onPrimary: Colors.black,
        onSurface: textPrimary,
      ),
      // ── Typography — Cormorant Garamond for headings, Jost for body
      textTheme: TextTheme(
        displayLarge: GoogleFonts.cormorantGaramond(
          fontSize: 48, fontWeight: FontWeight.w300, color: textPrimary,
          letterSpacing: -0.5,
        ),
        displayMedium: GoogleFonts.cormorantGaramond(
          fontSize: 36, fontWeight: FontWeight.w300, color: textPrimary,
        ),
        displaySmall: GoogleFonts.cormorantGaramond(
          fontSize: 28, fontWeight: FontWeight.w400, color: textPrimary,
        ),
        headlineLarge: GoogleFonts.cormorantGaramond(
          fontSize: 24, fontWeight: FontWeight.w400, color: textPrimary,
          fontStyle: FontStyle.italic,
        ),
        headlineMedium: GoogleFonts.cormorantGaramond(
          fontSize: 20, fontWeight: FontWeight.w400, color: textPrimary,
        ),
        titleLarge: GoogleFonts.jost(
          fontSize: 16, fontWeight: FontWeight.w500, color: textPrimary,
          letterSpacing: 0.3,
        ),
        titleMedium: GoogleFonts.jost(
          fontSize: 14, fontWeight: FontWeight.w500, color: textPrimary,
        ),
        bodyLarge: GoogleFonts.jost(
          fontSize: 15, fontWeight: FontWeight.w400, color: textPrimary,
        ),
        bodyMedium: GoogleFonts.jost(
          fontSize: 13, fontWeight: FontWeight.w400, color: textMuted,
        ),
        labelLarge: GoogleFonts.jost(
          fontSize: 12, fontWeight: FontWeight.w500, color: textGold,
          letterSpacing: 1.2, 
        ),
        labelSmall: GoogleFonts.jost(
          fontSize: 10, fontWeight: FontWeight.w400, color: textMuted,
          letterSpacing: 0.5,
        ),
      ),
      // ── App bar ─────────────────────────────────────────────────────────────
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: gold),
        titleTextStyle: TextStyle(
          fontFamily: 'Cormorant Garamond',
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: textPrimary,
        ),
      ),
      // ── Bottom nav bar ───────────────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xF00A0A0F),
        indicatorColor: const Color(0x20D4AF37),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return GoogleFonts.jost(
            fontSize: 10,
            color: isSelected ? gold : textMuted,
            letterSpacing: 0.5,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(color: isSelected ? gold : textMuted, size: 22);
        }),
      ),
      // ── Card ────────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: glass,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: border, width: 0.5),
        ),
      ),
      // ── Elevated button ─────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: gold,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: GoogleFonts.jost(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        ),
      ),
      // ── Input decoration ────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: glass,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border, width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border, width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: gold, width: 1),
        ),
        hintStyle: GoogleFonts.jost(color: textMuted, fontSize: 14),
        labelStyle: GoogleFonts.jost(color: textGold, fontSize: 11, letterSpacing: 0.5),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  // ── Gradient helpers ────────────────────────────────────────────────────────
  static LinearGradient get goldGradient => const LinearGradient(
    colors: [goldLight, gold, goldDark],
    begin: Alignment.topLeft, end: Alignment.bottomRight,
  );

  static LinearGradient darkOverlayGradient({double opacity = 0.85}) =>
    LinearGradient(
      colors: [Colors.black.withOpacity(opacity), Colors.transparent],
      begin: Alignment.bottomCenter, end: Alignment.topCenter,
    );

  static LinearGradient categoryGradient(String category) {
    switch (category) {
      case 'marriage': return const LinearGradient(colors: weddingGrad, begin: Alignment.topLeft, end: Alignment.bottomRight);
      case 'birthday': return const LinearGradient(colors: birthdayGrad, begin: Alignment.topLeft, end: Alignment.bottomRight);
      case 'baby':     return const LinearGradient(colors: babyGrad,     begin: Alignment.topLeft, end: Alignment.bottomRight);
      case 'traditional': return const LinearGradient(colors: traditionalGrad, begin: Alignment.topLeft, end: Alignment.bottomRight);
      case 'corporate':   return const LinearGradient(colors: corporateGrad,   begin: Alignment.topLeft, end: Alignment.bottomRight);
      default: return const LinearGradient(colors: weddingGrad, begin: Alignment.topLeft, end: Alignment.bottomRight);
    }
  }
}
