import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Black & beige palette (beige taken from the portrait).
class C {
  static const bg = Color(0xFF0A0A0A);
  static const bg2 = Color(0xFF0D0C0B);
  static const surface = Color(0xFF131211);
  static const surface2 = Color(0xFF1A1816);
  static const line = Color(0xFF2A2621);
  static const ink = Color(0xFFF3EEE7);
  static const muted = Color(0xFFA59D93);
  static const beige = Color(0xFFC9A57E);
  static const beigeLight = Color(0xFFE8D5BC);
  static const beigeDeep = Color(0xFF8C6A4A);
  static const onBeige = Color(0xFF14110E);
  static const phone = Color(0xFF050505);
  static const phoneEdge = Color(0xFF3A332C);
  static const cream = Color(0xFFF6F1EA);

  static Color a(Color c, double opacity) => c.withAlpha((opacity * 255).round());

  static const beigeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [beigeLight, beige, Color(0xFFA8835C)],
    stops: [0, .55, 1],
  );
}

class AppText {
  static TextStyle base(bool isAr) =>
      isAr ? GoogleFonts.ibmPlexSansArabic(color: C.ink) : GoogleFonts.plusJakartaSans(color: C.ink);

  static ThemeData theme(bool isAr) {
    final t = isAr ? GoogleFonts.ibmPlexSansArabicTextTheme() : GoogleFonts.plusJakartaSansTextTheme();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: C.bg,
      colorScheme: const ColorScheme.dark(
        primary: C.beige,
        onPrimary: C.onBeige,
        secondary: C.beigeLight,
        surface: C.surface,
        onSurface: C.ink,
        error: Color(0xFFF87171),
      ),
      textTheme: t.apply(bodyColor: C.ink, displayColor: C.ink),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: C.beige,
        selectionColor: C.a(C.beige, .35),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: C.bg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.line, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.line, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.beige, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFF87171), width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFF87171), width: 1.5)),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: C.surface2,
        contentTextStyle: TextStyle(color: C.ink),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Screen-size helpers.
class Bp {
  static bool phone(BuildContext c) => MediaQuery.sizeOf(c).width < 700;
  static bool narrow(BuildContext c) => MediaQuery.sizeOf(c).width < 1000;
  static double gutter(BuildContext c) {
    final w = MediaQuery.sizeOf(c).width;
    return (w * .05).clamp(16, 72).toDouble();
  }
}
