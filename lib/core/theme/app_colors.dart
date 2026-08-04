/// app_colors.dart
///
/// Zen Khata brand colour palette.
///
/// Material 3 roles (primary, secondary, surface, error …) are generated
/// automatically from [seedColor] via ColorScheme.fromSeed inside
/// [AppTheme].  The constants here fill the gaps: success, warning,
/// income/expense tinting, KYC-status colours, and neutral greys that
/// aren't covered by any M3 semantic role.

library;

import 'package:flutter/material.dart';

abstract final class AppColors {
  // ─── Brand Seed ─────────────────────────────────────────────────────────
  /// Deep cobalt blue — seed for the Material 3 colour scheme.
  /// All M3 tonal palettes (primaryContainer, surfaceTint, etc.) derive
  /// from this single value.
  static const Color seed = Color(0xFF1A5EB8);

  // ─── Direct Brand Shades ─────────────────────────────────────────────────
  /// Darkest brand blue — used for AppBar/nav backgrounds in light mode.
  static const Color blueDark = Color(0xFF0D3B7A);

  /// Mid brand blue — primary action colour (buttons, FABs, links).
  static const Color blueMid = Color(0xFF1A5EB8);

  /// Bright blue — active tab indicators, highlighted chips.
  static const Color blueBright = Color(0xFF2979FF);

  /// Very light blue tint — card backgrounds, chip fills in light mode.
  static const Color blueLight = Color(0xFFE3EEFF);

  // ─── Semantic Colours ────────────────────────────────────────────────────
  /// Positive ledger entries / income bars.
  static const Color income = Color(0xFF1DB954);

  /// Darker income shade for text on light backgrounds.
  static const Color incomeDark = Color(0xFF1A8F40);

  /// Negative ledger entries / expense bars.
  static const Color expense = Color(0xFFE53935);

  /// Darker expense shade for text on light backgrounds.
  static const Color expenseDark = Color(0xFFC62828);

  /// Error color
  static const Color error = Color(0xFFE53935);

  /// Stock in movements.
  static const Color stockIn = Color(0xFF43A047);

  /// Stock out movements.
  static const Color stockOut = Color(0xFFFB8C00);

  /// Warning / low-stock threshold alerts.
  static const Color warning = Color(0xFFF59E0B);

  /// Dark warning shade.
  static const Color warningDark = Color(0xFFB45309);

  // ─── KYC Status Colours ──────────────────────────────────────────────────
  static const Color kycPending = Color(0xFFF59E0B);
  static const Color kycApproved = Color(0xFF1DB954);
  static const Color kycRejected = Color(0xFFE53935);
  static const Color kycResubmit = Color(0xFF8B5CF6);

  // ─── Neutral Scale ───────────────────────────────────────────────────────
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // ─── Dark-mode surface overrides ─────────────────────────────────────────
  /// Elevation 0 surface in dark mode.
  static const Color darkSurface = Color(0xFF121212);

  /// Elevation 1 card in dark mode.
  static const Color darkCard = Color(0xFF1E1E2E);

  /// Divider / border in dark mode.
  static const Color darkDivider = Color(0xFF2A2A3C);

  // ─── Gradient helpers ────────────────────────────────────────────────────
  /// Primary gradient used on the Splash screen and key cards.
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blueDark, blueBright],
  );

  /// Subtle income gradient for summary cards.
  static const LinearGradient incomeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1DB954), Color(0xFF4ADE80)],
  );

  /// Subtle expense gradient for summary cards.
  static const LinearGradient expenseGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE53935), Color(0xFFFF6B6B)],
  );
}
