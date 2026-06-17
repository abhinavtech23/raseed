import 'package:flutter/material.dart';

/// Raseed 5-theme color system
/// Each theme provides a full ColorScheme for both light and dark modes.
enum AppColorTheme {
  emerald,
  royalBlue,
  charcoal,
  terracotta,
  purple,
}

class AppColorSchemes {
  AppColorSchemes._();

  static const Map<AppColorTheme, String> themeNames = {
    AppColorTheme.emerald: 'Emerald',
    AppColorTheme.royalBlue: 'Royal Blue',
    AppColorTheme.charcoal: 'Charcoal',
    AppColorTheme.terracotta: 'Terracotta',
    AppColorTheme.purple: 'Purple',
  };

  // ─── Emerald ────────────────────────────────────
  static const _emeraldPrimary = Color(0xFF10B981);
  static const _emeraldSecondary = Color(0xFF34D399);

  // ─── Royal Blue ─────────────────────────────────
  static const _royalBluePrimary = Color(0xFF3B82F6);
  static const _royalBlueSecondary = Color(0xFF60A5FA);

  // ─── Charcoal ───────────────────────────────────
  static const _charcoalPrimary = Color(0xFF6B7280);
  static const _charcoalSecondary = Color(0xFF9CA3AF);

  // ─── Terracotta ─────────────────────────────────
  static const _terracottaPrimary = Color(0xFFEA580C);
  static const _terracottaSecondary = Color(0xFFFB923C);

  // ─── Purple ─────────────────────────────────────
  static const _purplePrimary = Color(0xFF8B5CF6);
  static const _purpleSecondary = Color(0xFFA78BFA);

  /// Get ColorScheme for a given theme and brightness
  static ColorScheme getColorScheme(AppColorTheme theme, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    switch (theme) {
      case AppColorTheme.emerald:
        return _buildScheme(
          _emeraldPrimary,
          _emeraldSecondary,
          isDark,
          darkSurface: const Color(0xFF0F172A),
          lightSurface: const Color(0xFFF0FDF4),
        );
      case AppColorTheme.royalBlue:
        return _buildScheme(
          _royalBluePrimary,
          _royalBlueSecondary,
          isDark,
          darkSurface: const Color(0xFF0F172A),
          lightSurface: const Color(0xFFEFF6FF),
        );
      case AppColorTheme.charcoal:
        return _buildScheme(
          _charcoalPrimary,
          _charcoalSecondary,
          isDark,
          darkSurface: const Color(0xFF111827),
          lightSurface: const Color(0xFFF3F4F6),
        );
      case AppColorTheme.terracotta:
        return _buildScheme(
          _terracottaPrimary,
          _terracottaSecondary,
          isDark,
          darkSurface: const Color(0xFF1C1917),
          lightSurface: const Color(0xFFFFF7ED),
        );
      case AppColorTheme.purple:
        return _buildScheme(
          _purplePrimary,
          _purpleSecondary,
          isDark,
          darkSurface: const Color(0xFF1E1B4B),
          lightSurface: const Color(0xFFF5F3FF),
        );
    }
  }

  static ColorScheme _buildScheme(
    Color primary,
    Color secondary,
    bool isDark, {
    required Color darkSurface,
    required Color lightSurface,
  }) {
    if (isDark) {
      return ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: darkSurface,
        onSurface: const Color(0xFFE2E8F0),
        surfaceContainerHighest: Color.lerp(darkSurface, Colors.white, 0.08)!,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        error: const Color(0xFFEF4444),
        onError: Colors.white,
        tertiary: secondary.withValues(alpha: 0.3),
        outline: Colors.white.withValues(alpha: 0.12),
        outlineVariant: Colors.white.withValues(alpha: 0.06),
        inverseSurface: const Color(0xFFF1F5F9),
        onInverseSurface: const Color(0xFF1E293B),
      );
    } else {
      return ColorScheme.light(
        primary: primary,
        secondary: secondary,
        surface: lightSurface,
        onSurface: const Color(0xFF1E293B),
        surfaceContainerHighest: Colors.white,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        error: const Color(0xFFDC2626),
        onError: Colors.white,
        tertiary: primary.withValues(alpha: 0.08),
        outline: const Color(0xFFCBD5E1),
        outlineVariant: const Color(0xFFE2E8F0),
        inverseSurface: const Color(0xFF1E293B),
        onInverseSurface: const Color(0xFFF1F5F9),
      );
    }
  }

  /// Gradient colors for cards/buttons based on theme
  static List<Color> getPrimaryGradient(AppColorTheme theme) {
    switch (theme) {
      case AppColorTheme.emerald:
        return [_emeraldPrimary, const Color(0xFF059669)];
      case AppColorTheme.royalBlue:
        return [_royalBluePrimary, const Color(0xFF2563EB)];
      case AppColorTheme.charcoal:
        return [_charcoalPrimary, const Color(0xFF4B5563)];
      case AppColorTheme.terracotta:
        return [_terracottaPrimary, const Color(0xFFC2410C)];
      case AppColorTheme.purple:
        return [_purplePrimary, const Color(0xFF7C3AED)];
    }
  }
}
