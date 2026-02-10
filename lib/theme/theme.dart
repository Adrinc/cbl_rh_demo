import 'package:flutter/material.dart';

/// Sistema de Temas para Gestión de Recursos Humanos Demo
/// Usa ThemeExtension para integración con Material 3
class AppTheme extends ThemeExtension<AppTheme> {
  // Colores principales
  final Color primary;
  final Color primaryHover;
  final Color secondary;
  final Color secondaryHover;
  final Color accent;
  final Color neutral;

  // Colores de estado
  final Color success;
  final Color warning;
  final Color error;

  // Fondos
  final Color background;
  final Color surface;
  final Color border;

  // Textos
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;

  const AppTheme({
    required this.primary,
    required this.primaryHover,
    required this.secondary,
    required this.secondaryHover,
    required this.accent,
    required this.neutral,
    required this.success,
    required this.warning,
    required this.error,
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
  });

  /// Tema claro (Light Mode)
  factory AppTheme.light() {
    return const AppTheme(
      // Primarios
      primary: Color(0xFF1E40AF), // Deep institutional blue
      primaryHover: Color(0xFF2563EB),
      secondary: Color(0xFF10B981), // Emerald green - wellness
      secondaryHover: Color(0xFF059669),
      accent: Color(0xFF8B5CF6), // Purple - talent/evaluations
      neutral: Color(0xFF64748B), // Gray - pending
      // Estados
      success: Color(0xFF10B981), // Green - approved/present
      warning: Color(0xFFF59E0B), // Amber - review/late
      error: Color(0xFFEF4444), // Red - absent/inactive
      // Fondos
      background: Color(0xFFF8FAFC), // Light gray
      surface: Color(0xFFFFFFFF), // White
      border: Color(0xFFE5E7EB), // Light border
      // Textos
      textPrimary: Color(0xFF0F172A), // Dark blue-gray
      textSecondary: Color(0xFF475569), // Medium gray
      textDisabled: Color(0xFF94A3B8), // Light gray
    );
  }

  /// Tema oscuro (Dark Mode)
  factory AppTheme.dark() {
    return const AppTheme(
      // Primarios
      primary: Color(0xFF3B82F6), // Bright blue
      primaryHover: Color(0xFF60A5FA),
      secondary: Color(0xFF34D399), // Light emerald
      secondaryHover: Color(0xFF10B981),
      accent: Color(0xFFA78BFA), // Light purple
      neutral: Color(0xFF94A3B8), // Light gray
      // Estados
      success: Color(0xFF34D399),
      warning: Color(0xFFFBBF24),
      error: Color(0xFFF87171),
      // Fondos
      background: Color(0xFF0F172A), // Deep dark blue
      surface: Color(0xFF1E293B), // Slate
      border: Color(0xFF334155), // Dark border
      // Textos
      textPrimary: Color(0xFFF1F5F9), // Off-white
      textSecondary: Color(0xFF94A3B8), // Light gray
      textDisabled: Color(0xFF64748B), // Muted gray
    );
  }

  @override
  ThemeExtension<AppTheme> copyWith({
    Color? primary,
    Color? primaryHover,
    Color? secondary,
    Color? secondaryHover,
    Color? accent,
    Color? neutral,
    Color? success,
    Color? warning,
    Color? error,
    Color? background,
    Color? surface,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
  }) {
    return AppTheme(
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      secondary: secondary ?? this.secondary,
      secondaryHover: secondaryHover ?? this.secondaryHover,
      accent: accent ?? this.accent,
      neutral: neutral ?? this.neutral,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
    );
  }

  @override
  ThemeExtension<AppTheme> lerp(ThemeExtension<AppTheme>? other, double t) {
    if (other is! AppTheme) return this;

    return AppTheme(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryHover: Color.lerp(secondaryHover, other.secondaryHover, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
    );
  }
}
