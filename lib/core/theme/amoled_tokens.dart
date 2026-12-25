import 'package:flutter/material.dart';

/// AMOLED-first design tokens for the Hi-Fi Music Player.
abstract final class AmoledTokens {
  // Surfaces
  static const Color bgCanvas = Color(0xFF000000);
  static const Color bgSurface1 = Color(0xFF0A0A0C);
  static const Color bgSurface2 = Color(0xFF121216);
  static const Color bgSurface3 = Color(0xFF1C1C22);

  // Borders & Dividers
  static const Color borderSubtle = Color(0x14FFFFFF); // rgba(255,255,255,0.08)

  // Typography Colors
  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF71717A);

  // Accent & Status
  static const Color accentDefault = Color(0xFF38BDF8);
  static const Color statusError = Color(0xFFEF4444);
  static const Color statusWarning = Color(0xFFF59E0B);
  static const Color statusSuccess = Color(0xFF22C55E);

  // Radii & Spacing
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusPill = 999;

  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 24;

  // Accessibility
  static const double minTouchTarget = 48;
}
