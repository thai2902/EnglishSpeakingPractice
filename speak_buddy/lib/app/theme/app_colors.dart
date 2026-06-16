import 'package:flutter/material.dart';

/// SpeakBuddy color palette — warm, earthy tones inspired by the mockup designs.
///
/// The palette features a cream/beige foundation with warm browns for text,
/// coral/salmon accents, and sage green highlights. Designed to feel friendly,
/// approachable, and premium — matching Bara's personality.
class AppColors {
  AppColors._();

  // ─── Primary Palette ───────────────────────────────────────
  static const Color primary = Color(0xFFD4845A); // Warm amber/terra cotta
  static const Color primaryLight = Color(0xFFE8A882);
  static const Color primaryDark = Color(0xFFB86B3E);

  // ─── Accent ────────────────────────────────────────────────
  static const Color accent = Color(0xFF7FB3A8); // Sage/teal green
  static const Color accentLight = Color(0xFFA8D4CB);
  static const Color accentDark = Color(0xFF5A9589);

  // ─── Coral / Highlight ─────────────────────────────────────
  static const Color coral = Color(0xFFE8907A);
  static const Color coralLight = Color(0xFFF5B8A8);

  // ─── Background & Surface ─────────────────────────────────
  static const Color background = Color(0xFFFAF5EF); // Warm cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5EDE3); // Light beige card
  static const Color surfaceTonal = Color(0xFFFFF3E8); // Warm tonal container

  // ─── Text ──────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF3D2C1E); // Dark brown
  static const Color textSecondary = Color(0xFF6B5A4E); // Medium brown
  static const Color textTertiary = Color(0xFF9E8E82); // Light brown
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Functional ────────────────────────────────────────────
  static const Color success = Color(0xFF6ABF69);
  static const Color warning = Color(0xFFF5C242);
  static const Color error = Color(0xFFE05555);
  static const Color info = Color(0xFF5B9BD5);

  // ─── Bara-Specific ─────────────────────────────────────────
  static const Color baraBody = Color(0xFFC4A882); // Bara's fur color
  static const Color baraHoodie = Color(0xFF5B8DB8); // Bara's blue hoodie

  // ─── Streak / Gamification ─────────────────────────────────
  static const Color streakFire = Color(0xFFFF8C42);
  static const Color xpGold = Color(0xFFFFB740);
  static const Color levelBadge = Color(0xFF6C63FF);

  // ─── Misc ──────────────────────────────────────────────────
  static const Color divider = Color(0xFFE8DDD3);
  static const Color shadow = Color(0x1A3D2C1E);
  static const Color overlay = Color(0x803D2C1E);

  // ─── Score Color Mapping ───────────────────────────────────
  static Color scoreColor(double score) {
    if (score >= 80) return success;
    if (score >= 60) return warning;
    return error;
  }
}
