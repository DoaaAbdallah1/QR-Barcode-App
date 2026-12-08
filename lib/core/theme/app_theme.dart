import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/app_controller.dart';

class AppTheme {
  static ColorScheme _scheme(Brightness b, ThemeStyle s) {
    final light = b == Brightness.light;
    final isMono = s == ThemeStyle.mono;

    // 1. Primary Color: Soft Sage/Lime Green (matching the Play button & Intercom icon in the image)
    final Color primary = isMono
        ? (light ? const Color(0xFF09090B) : const Color(0xFFFFFFFF))
        : (light ? const Color(0xFFB5D36A) : const Color(0xFFC5E17A));

    // Crisp white or deep olive-charcoal text on primary
    final Color onPrimary = isMono
        ? (light ? Colors.white : Colors.black)
        : const Color(0xFF1F2418);

    // 2. Secondary Color: Deep Matte Charcoal (matching the Intercom & Bottom Nav pill bars in the image)
    final Color secondary = isMono
        ? primary
        : (light ? const Color(0xFF242625) : const Color(0xFFE5E7EB));

    final Color onSecondary = isMono
        ? onPrimary
        : (light ? const Color(0xFFFFFFFF) : const Color(0xFF181918));

    // 3. Soft Tinted Containers (matching the Energy Consumption light lime circle & subtle pills)
    final Color primaryContainer = isMono
        ? (light ? const Color(0xFFE4E4E7) : const Color(0xFF27272A))
        : (light ? const Color(0xFFF1F6E4) : const Color(0xFF2E3520));

    final Color secondaryContainer = isMono
        ? primaryContainer
        : (light ? const Color(0xFFEBECE8) : const Color(0xFF2A2C2B));

    return ColorScheme(
      brightness: b,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: isMono
          ? (light ? const Color(0xFF18181B) : Colors.white)
          : (light ? const Color(0xFF3A471E) : const Color(0xFFD9ED9F)),
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: isMono
          ? (light ? const Color(0xFF18181B) : Colors.white)
          : (light ? const Color(0xFF242625) : const Color(0xFFF3F4F2)),
      error: light ? const Color(0xFFEF4444) : const Color(0xFFF87171),
      onError: light ? Colors.white : Colors.black,
      // Warm Off-White / Alabaster canvas (matching the image background) & Deep Matte Charcoal in Dark Mode
      surface: isMono
          ? (light ? Colors.white : Colors.black)
          : (light ? const Color(0xFFF7F7F5) : const Color(0xFF141514)),
      onSurface: isMono
          ? (light ? const Color(0xFF18181B) : const Color(0xFFFAFAFA))
          : (light ? const Color(0xFF1F2120) : const Color(0xFFF3F4F2)),
      // Pure crisp white floating cards (matching the Media, Weather & Energy cards in the image)
      surfaceContainer: isMono
          ? (light ? const Color(0xFFF4F4F5) : const Color(0xFF121215))
          : (light ? const Color(0xFFFFFFFF) : const Color(0xFF1E201F)),
      outline: isMono
          ? (light ? const Color(0xFFE4E4E7) : const Color(0xFF27272A))
          : (light ? const Color(0xFFEAECE8) : const Color(0xFF2C2E2D)),
      outlineVariant: light ? const Color(0xFFF0F1EE) : const Color(0xFF232524),
      onSurfaceVariant:
          light ? const Color(0xFF8C8F8D) : const Color(0xFF9CA09D),
    );
  }

  static ThemeData build(Brightness b, String lang, ThemeStyle style) {
    final cs = _scheme(b, style);
    final base = ThemeData(
      brightness: b,
      colorScheme: cs,
      useMaterial3: true,
      scaffoldBackgroundColor: cs.surface,
    );
    final text = lang == 'ar'
        ? GoogleFonts.cairoTextTheme(base.textTheme)
        : GoogleFonts.interTextTheme(base.textTheme);

    return base.copyWith(
      textTheme:
          text.apply(bodyColor: cs.onSurface, displayColor: cs.onSurface),
      cardTheme: CardThemeData(
        color: cs.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
              24), // Soft pill-like rounded corners matching the image
          side: BorderSide(color: cs.outline, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cs.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cs.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cs.primary, width: 2),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? cs.primary
                : cs.secondaryContainer,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? cs.onPrimary
                : cs.onSurfaceVariant,
          ),
          iconColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? cs.onPrimary
                : cs.onSurfaceVariant,
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          side: const WidgetStatePropertyAll(BorderSide.none),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
        //  backgroundColor: cs.secondaryContainer,
          foregroundColor: cs.primary,
          minimumSize: const Size.fromHeight(54),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          side: BorderSide(color: cs.primary),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          minimumSize: const Size.fromHeight(54),
          elevation: 0,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            letterSpacing: 0.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
    );
  }
}
