import 'package:flutter/material.dart';

class AppPallete {
  // ────────────────────────────────────────────────
  // Backgrounds & Surfaces – Elevated warm neutrals (2026 premium minimal trend)
  static const Color backgroundColor   = Color(0xFFFCFAF5);     // Very soft warm off-white – welcoming & eye-friendly
  static const Color surfaceColor      = Color(0xFFFFFFFF);     // Clean white for cards, sheets, inputs
  static const Color softSurface       = Color(0xFFF8F5EF);     // Ultra-light warm gray for subtle sections/alternates
  static const Color cardElevation     = Color(0xFFFFFFFF);     // Cards with light shadow

  // ────────────────────────────────────────────────
  // Primary – Modern vivid teal (clean, tech-trust, freshness – perfect for services)
  static const Color primary           = Color(0xFF0EA5E9);     // Bright sky-teal – very current 2026 favorite
  static const Color primaryLight      = Color(0xFF7DD3FC);     // Lighter variant for focus/hover/gradients
  static const Color primaryDark       = Color(0xFF0284C7);
  static const Color onPrimary         = Color(0xFFFFFFFF);     // White text/icons on primary

  // ────────────────────────────────────────────────
  // Accent – Bold coral/vivid (energetic CTAs, alerts – dopamine hit without chaos)
  static const Color accent            = Color(0xFFF87171);     // Soft but punchy coral-red – inviting & modern
  static const Color accentSoft        = Color(0xFFFFF1F1);     // Very pale blush for subtle backgrounds/highlights

  // ────────────────────────────────────────────────
  // Gradients – Subtle modern depth (use in headers, login top, promo banners)
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0EA5E9), Color(0xFF7DD3FC)],           // Teal → light sky flow
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFF87171), Color(0xFFFFA5A5)],           // Coral → soft peach
  );

  // ────────────────────────────────────────────────
  // Text & Neutrals – Sharp & readable
  static const Color textPrimary       = Color(0xFF0F172A);     // Deep slate – modern dark text
  static const Color textSecondary     = Color(0xFF9CA3AF);    // Mid-gray for subtitles/labels
  static const Color textTertiary      = Color(0xFF64748B);     // Lighter gray for hints
  static const Color textHint          = Color(0xFF9CA3AF);

  // Borders / Dividers – Subtle & clean
  static const Color borderColor       = Color(0xFFE2E8F0);
  static const Color dividerColor      = Color(0xFFE5E7EB);

  // ────────────────────────────────────────────────
  // Semantic / Status colors
  static const Color error             = Color(0xFFDC2626);     // Clean red
  static const Color success           = Color(0xFF16A34A);     // Fresh green
  static const Color info              = Color(0xFF2563EB);     // Trust blue
  static const Color warning           = accent;        // Coral for warnings

  static Color get cyanColor => Colors.cyanAccent;

  static const Color white             = Colors.white;
  static const Color black             = Colors.black;
  static const Color transparent       = Colors.transparent;


  // ───────────── Whites / Backgrounds
  static const Color offWhite     = Color(0xFFFCFAF5);
  static const Color lightCream   = Color(0xFFF8F5EF);

  // ───────────── Blues
  static const Color skyBlue      = Color(0xFF0EA5E9);
  static const Color lightBlue    = Color(0xFF7DD3FC);
  static const Color darkBlue     = Color(0xFF0284C7);
  static const Color royalBlue    = Color(0xFF2563EB);

  // ───────────── Reds
  static const Color coralRed     = Color(0xFFF87171);
  static const Color lightCoral   = Color(0xFFFFA5A5);
  static const Color softRed      = Color(0xFFFFF1F1);
  static const Color darkRed      = Color(0xFFDC2626);

  // ───────────── Greens
  static const Color green        = Color(0xFF16A34A);

  // ───────────── Grays
  static const Color darkGray     = Color(0xFF0F172A);
  static const Color gray         = Color(0xFF475569);
  static const Color lightGray    = Color(0xFF64748B);
  static const Color hintGray     = Color(0xFF9CA3AF);

  // ───────────── Borders
  static const Color borderGray   = Color(0xFFE2E8F0);
  static const Color dividerGray  = Color(0xFFE5E7EB);

  // ───────────── Gradients
  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [skyBlue, lightBlue],
  );

  static const LinearGradient redGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [coralRed, lightCoral],
  );

  // ───────────── Additional Common Colors (NEW)
  static const Color orange      = Colors.orange;
  static const Color deepOrange  = Colors.deepOrange;
  static const Color yellow      = Colors.yellow;
  static const Color amber       = Colors.amber;

  static const Color teal        = Colors.teal;
  static const Color cyan        = Colors.cyan;
  static const Color indigo      = Colors.indigo;
  static const Color purple      = Colors.purple;
  static const Color deepPurple  = Colors.deepPurple;
  static const Color pink        = Colors.pink;

  static const Color lime        = Colors.lime;
  static const Color lightGreen  = Colors.lightGreen;

  static const Color brown       = Colors.brown;
  static const Color blueGrey    = Colors.blueGrey;

  static Color get cyanAccent => Colors.cyanAccent;
}