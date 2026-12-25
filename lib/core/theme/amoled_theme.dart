import 'package:flutter/material.dart';

import 'amoled_tokens.dart';

/// Builds the AMOLED dark [ThemeData] with optional dynamic accent override.
abstract final class AmoledTheme {
  static ThemeData build({Color accent = AmoledTokens.accentDefault}) {
    final colorScheme = ColorScheme.dark(
      primary: accent,
      onPrimary: AmoledTokens.bgCanvas,
      secondary: accent,
      onSecondary: AmoledTokens.bgCanvas,
      surface: AmoledTokens.bgSurface1,
      onSurface: AmoledTokens.textPrimary,
      surfaceContainerLowest: AmoledTokens.bgCanvas,
      surfaceContainerLow: AmoledTokens.bgSurface1,
      surfaceContainer: AmoledTokens.bgSurface2,
      surfaceContainerHigh: AmoledTokens.bgSurface3,
      outline: AmoledTokens.borderSubtle,
      outlineVariant: AmoledTokens.borderSubtle,
      error: AmoledTokens.statusError,
      onError: AmoledTokens.textPrimary,
    );

    const baseTextTheme = TextTheme(
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AmoledTokens.textPrimary,
        letterSpacing: -0.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AmoledTokens.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AmoledTokens.textPrimary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AmoledTokens.textSecondary,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AmoledTokens.textSecondary,
        fontFeatures: [FontFeature.tabularFigures()],
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AmoledTokens.bgCanvas,
      canvasColor: AmoledTokens.bgCanvas,
      textTheme: baseTextTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AmoledTokens.bgCanvas,
        foregroundColor: AmoledTokens.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AmoledTokens.bgSurface2,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmoledTokens.radiusMd),
          side: const BorderSide(color: AmoledTokens.borderSubtle),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AmoledTokens.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AmoledTokens.bgSurface1,
        indicatorColor: accent.withValues(alpha: 0.16),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: accent);
          }
          return const IconThemeData(color: AmoledTokens.textMuted);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: accent,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AmoledTokens.textMuted,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AmoledTokens.bgSurface1,
        indicatorColor: accent.withValues(alpha: 0.16),
        selectedIconTheme: IconThemeData(color: accent),
        unselectedIconTheme: const IconThemeData(color: AmoledTokens.textMuted),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(
            AmoledTokens.minTouchTarget,
            AmoledTokens.minTouchTarget,
          ),
        ),
      ),
    );
  }
}
