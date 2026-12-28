import 'package:flutter/material.dart';

/// Brand colours that stay consistent across light and dark themes.
class AppColors {
  AppColors._();

  static const Color navy = Color(0xFF0A1D3F);
  static const Color navyDeep = Color(0xFF06142C);
  static const Color navyMid = Color(0xFF143566);
  static const Color royal = Color(0xFF1B4B8F);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF2D98B);
  static const Color goldDark = Color(0xFFA8841E);
  static const Color ivory = Color(0xFFF7F6F2);
  static const Color white = Colors.white;
  static const Color slate = Color(0xFF5B6779);
  static const Color success = Color(0xFF1B8A5A);
  static const Color danger = Color(0xFFC0392B);
  static const Color warning = Color(0xFFD97706);
  static const Color info = Color(0xFF2563EB);
  static const Color plum = Color(0xFF6D4AA6);
  static const Color teal = Color(0xFF0F766E);

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFF3D67A), Color(0xFFD4AF37)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient navyGradient = LinearGradient(
    colors: [Color(0xFF0A1D3F), Color(0xFF143566)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF06142C), Color(0xFF0A1D3F), Color(0xFF143566)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Theme-aware semantic colours exposed through [ThemeData.extensions].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.navy,
    required this.navyDeep,
    required this.navyMid,
    required this.gold,
    required this.goldSoft,
    required this.onGold,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.success,
    required this.successSoft,
    required this.danger,
    required this.dangerSoft,
    required this.warning,
    required this.warningSoft,
    required this.shadow,
    required this.overlayOnDark,
  });

  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color navy;
  final Color navyDeep;
  final Color navyMid;
  final Color gold;
  final Color goldSoft;
  final Color onGold;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color success;
  final Color successSoft;
  final Color danger;
  final Color dangerSoft;
  final Color warning;
  final Color warningSoft;
  final Color shadow;
  final Color overlayOnDark;

  static const AppPalette light = AppPalette(
    background: Color(0xFFF7F6F2),
    surface: Colors.white,
    surfaceAlt: Color(0xFFEEF2F8),
    navy: AppColors.navy,
    navyDeep: AppColors.navyDeep,
    navyMid: AppColors.navyMid,
    gold: AppColors.gold,
    goldSoft: Color(0xFFFBF3DC),
    onGold: AppColors.navyDeep,
    textPrimary: Color(0xFF0A1D3F),
    textSecondary: Color(0xFF4E5B70),
    textMuted: Color(0xFF8793A6),
    border: Color(0xFFE4E8F0),
    success: AppColors.success,
    successSoft: Color(0xFFE6F4EC),
    danger: AppColors.danger,
    dangerSoft: Color(0xFFFBEAE8),
    warning: AppColors.warning,
    warningSoft: Color(0xFFFDF3E3),
    shadow: Color(0x140A1D3F),
    overlayOnDark: Colors.white,
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF07152B),
    surface: Color(0xFF0F2344),
    surfaceAlt: Color(0xFF17305A),
    navy: AppColors.navy,
    navyDeep: AppColors.navyDeep,
    navyMid: AppColors.navyMid,
    gold: AppColors.gold,
    goldSoft: Color(0xFF332B15),
    onGold: AppColors.navyDeep,
    textPrimary: Color(0xFFF4F7FC),
    textSecondary: Color(0xFFB5C2D6),
    textMuted: Color(0xFF7F90AA),
    border: Color(0xFF213A62),
    success: Color(0xFF4CC38A),
    successSoft: Color(0xFF113329),
    danger: Color(0xFFF0776A),
    dangerSoft: Color(0xFF3A1C1A),
    warning: Color(0xFFF2B155),
    warningSoft: Color(0xFF3A2C12),
    shadow: Color(0x66000000),
    overlayOnDark: Colors.white,
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? navy,
    Color? navyDeep,
    Color? navyMid,
    Color? gold,
    Color? goldSoft,
    Color? onGold,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? success,
    Color? successSoft,
    Color? danger,
    Color? dangerSoft,
    Color? warning,
    Color? warningSoft,
    Color? shadow,
    Color? overlayOnDark,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      navy: navy ?? this.navy,
      navyDeep: navyDeep ?? this.navyDeep,
      navyMid: navyMid ?? this.navyMid,
      gold: gold ?? this.gold,
      goldSoft: goldSoft ?? this.goldSoft,
      onGold: onGold ?? this.onGold,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      shadow: shadow ?? this.shadow,
      overlayOnDark: overlayOnDark ?? this.overlayOnDark,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      navy: Color.lerp(navy, other.navy, t)!,
      navyDeep: Color.lerp(navyDeep, other.navyDeep, t)!,
      navyMid: Color.lerp(navyMid, other.navyMid, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldSoft: Color.lerp(goldSoft, other.goldSoft, t)!,
      onGold: Color.lerp(onGold, other.onGold, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      overlayOnDark: Color.lerp(overlayOnDark, other.overlayOnDark, t)!,
    );
  }
}

/// Brightens accent colours so they stay readable on dark surfaces.
Color readableAccent(BuildContext context, Color color) {
  if (!context.isDark) return color;
  return Color.lerp(color, Colors.white, 0.42)!;
}

extension PaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;

  TextTheme get textTheme => Theme.of(this).textTheme;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
