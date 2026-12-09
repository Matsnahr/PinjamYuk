import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1E40AF);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primarySoft = Color(0xFFEAF2FF);
  static const Color primarySoftBorder = Color(0xFFD6E4FF);

  static const Color background = Color(0xFFF4F7FB);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE2E8F0);
  static const Color cardBorder = Color(0xFFE7EDF6);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color success = Color(0xFF10B981);
  static const Color warningStar = Color(0xFFF59E0B);
  static const Color avatarBg = Color(0xFFE2E8F0);
}

@immutable
class PinjamYukColors extends ThemeExtension<PinjamYukColors> {
  const PinjamYukColors({
    required this.isDark,
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
    required this.primarySoft,
    required this.primarySoftBorder,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.border,
    required this.cardBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.success,
    required this.successSoft,
    required this.successText,
    required this.warning,
    required this.warningSoft,
    required this.warningText,
    required this.danger,
    required this.dangerSoft,
    required this.avatarBg,
    required this.cardShadow,
  });

  final bool isDark;
  final Color primary;
  final Color primaryDark;
  final Color primaryLight;
  final Color primarySoft;
  final Color primarySoftBorder;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color border;
  final Color cardBorder;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color success;
  final Color successSoft;
  final Color successText;
  final Color warning;
  final Color warningSoft;
  final Color warningText;
  final Color danger;
  final Color dangerSoft;
  final Color avatarBg;
  final Color cardShadow;

  static const PinjamYukColors light = PinjamYukColors(
    isDark: false,
    primary: Color(0xFF2563EB),
    primaryDark: Color(0xFF1E40AF),
    primaryLight: Color(0xFF3B82F6),
    primarySoft: Color(0xFFEBF2FF),
    primarySoftBorder: Color(0xFFD6E4FF),
    background: Color(0xFFF4F7FB),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFF1F5FB),
    border: Color(0xFFE2E8F0),
    cardBorder: Color(0xFFE7EDF6),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF94A3B8),
    success: Color(0xFF10B981),
    successSoft: Color(0xFFDCFCE7),
    successText: Color(0xFF047857),
    warning: Color(0xFFF59E0B),
    warningSoft: Color(0xFFFEF3C7),
    warningText: Color(0xFFB45309),
    danger: Color(0xFFDC2626),
    dangerSoft: Color(0xFFFEE2E2),
    avatarBg: Color(0xFFE2E8F0),
    cardShadow: Color(0x0A0F172A),
  );

  static const PinjamYukColors dark = PinjamYukColors(
    isDark: true,
    primary: Color(0xFF3B82F6),
    primaryDark: Color(0xFF1D4ED8),
    primaryLight: Color(0xFF60A5FA),
    primarySoft: Color(0xFF172554),
    primarySoftBorder: Color(0xFF1E3A8A),
    background: Color(0xFF0B1120),
    surface: Color(0xFF131C31),
    surfaceVariant: Color(0xFF1A2540),
    border: Color(0xFF24324B),
    cardBorder: Color(0xFF1F2B42),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    success: Color(0xFF10B981),
    successSoft: Color(0xFF064E3B),
    successText: Color(0xFF6EE7B7),
    warning: Color(0xFFFBBF24),
    warningSoft: Color(0xFF451A03),
    warningText: Color(0xFFFCD34D),
    danger: Color(0xFFF87171),
    dangerSoft: Color(0xFF450A0A),
    avatarBg: Color(0xFF27354F),
    cardShadow: Color(0x33000000),
  );

  @override
  PinjamYukColors copyWith({
    bool? isDark,
    Color? primary,
    Color? primaryDark,
    Color? primaryLight,
    Color? primarySoft,
    Color? primarySoftBorder,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? border,
    Color? cardBorder,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? success,
    Color? successSoft,
    Color? successText,
    Color? warning,
    Color? warningSoft,
    Color? warningText,
    Color? danger,
    Color? dangerSoft,
    Color? avatarBg,
    Color? cardShadow,
  }) {
    return PinjamYukColors(
      isDark: isDark ?? this.isDark,
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      primarySoft: primarySoft ?? this.primarySoft,
      primarySoftBorder: primarySoftBorder ?? this.primarySoftBorder,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      border: border ?? this.border,
      cardBorder: cardBorder ?? this.cardBorder,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      successText: successText ?? this.successText,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      warningText: warningText ?? this.warningText,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      avatarBg: avatarBg ?? this.avatarBg,
      cardShadow: cardShadow ?? this.cardShadow,
    );
  }

  @override
  PinjamYukColors lerp(ThemeExtension<PinjamYukColors>? other, double t) {
    if (other is! PinjamYukColors) return this;
    return PinjamYukColors(
      isDark: t < 0.5 ? isDark : other.isDark,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      primarySoftBorder:
          Color.lerp(primarySoftBorder, other.primarySoftBorder, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      border: Color.lerp(border, other.border, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      successText: Color.lerp(successText, other.successText, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      warningText: Color.lerp(warningText, other.warningText, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      avatarBg: Color.lerp(avatarBg, other.avatarBg, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
    );
  }
}

extension PinjamYukColorsContext on BuildContext {
  PinjamYukColors get appColors =>
      Theme.of(this).extension<PinjamYukColors>() ?? PinjamYukColors.light;
}
