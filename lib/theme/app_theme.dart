import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─── COLOUR PALETTE ───────────────────────────────────────────────────────────
class AppColors {
  // Primary — Navy
  static const Color primary        = Color(0xFF2E5B8A); // Medium Navy
  static const Color primaryDark    = Color(0xFF1C3F66); // Deep Navy — headers/appbars
  static const Color primaryLight   = Color(0xFFDEEAF5); // Pale Navy tint — chips/bg

  // Secondary — Gold
  static const Color secondary      = Color(0xFFBF9430); // Medium Gold — highlights/CTAs
  static const Color secondaryLight = Color(0xFFF5E9C6); // Light Gold tint — badges

  // Accent — Teal/Aqua
  static const Color accent         = Color(0xFF2A8F8F); // Medium Teal — accents/badges
  static const Color accentLight    = Color(0xFFD0EFEF); // Pale Aqua tint

  // Neutral — Sand
  static const Color background     = Color(0xFFF0EDE6); // Warm sand — scaffold
  static const Color sand           = Color(0xFFF2EAD8); // Medium sand — cards
  static const Color sandLight      = Color(0xFFFAF7F1); // Near-white sand
  static const Color surface        = Color(0xFFFFFFFF); // White — cards
  static const Color surfaceVariant = Color(0xFFF7F4EE); // Pale sand — inputs

  // Text
  static const Color textPrimary    = Color(0xFF1E2B3A); // Dark navy-grey
  static const Color textSecondary  = Color(0xFF5A6B7D); // Medium slate
  static const Color textLight      = Color(0xFF9AABBF); // Hints/placeholders
  // alias kept for backwards compat across screens
  static const Color textMuted      = Color(0xFF9AABBF);

  // Status
  static const Color success        = Color(0xFF2A7A5A); // Teal-green
  static const Color warning        = Color(0xFFBF7E20); // Gold-amber
  static const Color error          = Color(0xFFC0392B); // Muted red / sale

  // Divider / border
  static const Color divider        = Color(0xFFDDD8CF); // Warm sand divider
  static const Color info           = Color(0xFF2E5B8A); // reuse primary navy

  // Legacy aliases so existing screen code compiles unchanged
  static const Color card           = surface;
  static const Color cardLight      = surfaceVariant;

  // ─── GRADIENTS ──────────────────────────────────────────────────────────────
  static LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1C3F66), Color(0xFF2E5B8A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF2A8F8F), Color(0xFF1C6F6F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFBF9430), Color(0xFF9A7520)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF2A7A5A), Color(0xFF1D5940)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card uses plain surface — no gradient needed on light theme
  static LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFAF7F1), Color(0xFFF2EAD8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gold/secondary gradient alias
  static LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFFBF9430), Color(0xFF9A7520)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Accent pink alias kept for any legacy references
  static const Color accentPink     = Color(0xFF2A8F8F);
  static const Color accentGold     = Color(0xFFBF9430);
}

// ─── APP THEME ────────────────────────────────────────────────────────────────
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary:   AppColors.primary,
        secondary: AppColors.secondary,
        surface:   AppColors.surface,
        error:     AppColors.error,
        onPrimary: Colors.white,
        onSurface: AppColors.textPrimary,
      ),

      // ── Typography ──────────────────────────────────────────────────────────
      // Display / headlines → Cormorant Garamond (elegant editorial serif)
      // Body / UI labels   → DM Sans (geometric, readable, modern)
      textTheme: TextTheme(
        displayLarge:  GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 48),
        displayMedium: GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 36),
        displaySmall:  GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 28),
        headlineLarge: GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 28),
        headlineMedium:GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 24),
        headlineSmall: GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 20),
        titleLarge:    GoogleFonts.dmSans(
          color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 18),
        titleMedium:   GoogleFonts.dmSans(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 16),
        titleSmall:    GoogleFonts.dmSans(
          color: AppColors.textPrimary, fontWeight: FontWeight.w500, fontSize: 14),
        bodyLarge:     GoogleFonts.dmSans(
          color: AppColors.textSecondary, fontWeight: FontWeight.w400, fontSize: 16),
        bodyMedium:    GoogleFonts.dmSans(
          color: AppColors.textSecondary, fontWeight: FontWeight.w400, fontSize: 14),
        bodySmall:     GoogleFonts.dmSans(
          color: AppColors.textLight, fontWeight: FontWeight.w400, fontSize: 12),
        labelLarge:    GoogleFonts.dmSans(
          color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
        labelMedium:   GoogleFonts.dmSans(
          color: AppColors.textSecondary, fontWeight: FontWeight.w500, fontSize: 12),
        labelSmall:    GoogleFonts.dmSans(
          color: AppColors.textLight, fontWeight: FontWeight.w400, fontSize: 11),
      ),

      // ── AppBar ──────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.white,
        titleTextStyle: GoogleFonts.cormorantGaramond(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // ── Bottom Nav ──────────────────────────────────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textLight,
        selectedLabelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w400, fontSize: 11),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // ── Cards ───────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 1,
        shadowColor: AppColors.primary.withOpacity(0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.divider),
        ),
      ),

      // ── Inputs ──────────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        labelStyle: GoogleFonts.dmSans(color: AppColors.textSecondary, fontSize: 14),
        hintStyle:  GoogleFonts.dmSans(color: AppColors.textLight, fontSize: 14),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),

      // ── Buttons ─────────────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 15),
          elevation: 2,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          textStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),

      // ── Switch / Chip ────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? AppColors.accent : AppColors.textLight),
        trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
            ? AppColors.accent.withOpacity(0.3)
            : AppColors.divider),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: AppColors.primaryLight,
        selectedColor: AppColors.primary,
        labelStyle: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide.none,
      ),

      // ── Divider ──────────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),

      // ── Dialog ───────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: GoogleFonts.cormorantGaramond(
          color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w700),
        contentTextStyle: GoogleFonts.dmSans(
          color: AppColors.textSecondary, fontSize: 14),
      ),

      // ── Snackbar ─────────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryDark,
        contentTextStyle: GoogleFonts.dmSans(color: Colors.white, fontSize: 13),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // ── Tab Bar ──────────────────────────────────────────────────────────────
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textLight,
        labelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 13),
        unselectedLabelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w400, fontSize: 13),
        indicatorColor: AppColors.primary,
        dividerColor: AppColors.divider,
      ),
    );
  }
}
