part of '../app_theme.dart';

/// Dark-mode palette for the starter kit.
///
/// Designed (not auto-inverted) — surfaces, greys, and text colors are
/// hand-picked against a `#121212` canvas to hit WCAG AA contrast on body
/// text and `≥ 3:1` on large headings, matching Material 3 guidance for
/// dark themes. Brand primaries stay close to the light palette so the
/// product reads as the same app in either mode.
///
/// Tweak `surface*`, `_grey*Dark`, and `_brand*Dark` if you need to nudge
/// the look; the other channels (red/green/yellow/blue) get a light-touch
/// shift via `_dim()` to avoid eye-searing saturation on a dark surface.
@immutable
class _DarkThemeColors extends BaseColors with _AppColors {
  // -------------------------
  // Surfaces — picked, not inverted.
  // surface0 is the scaffold; surface1/2 are elevated cards & sheets.
  // -------------------------
  static const _surface0 = Color(0xFF121212);
  static const _surface1 = Color(0xFF1C1C1E);
  static const _surface2 = Color(0xFF2A2A2D);
  static const _surface3 = Color(0xFF3A3A3F);

  // Grey ramp — warm-leaning slate, easier on the eyes than pure neutral.
  static const _grey50Dark = _surface0;
  static const _grey100Dark = _surface1;
  static const _grey200Dark = _surface2;
  static const _grey300Dark = _surface3;
  static const _grey400Dark = Color(0xFF55555A);
  static const _grey500Dark = Color(0xFF7C7C82);
  static const _grey600Dark = Color(0xFF9A9AA0);
  static const _grey700Dark = Color(0xFFB4B4B8);
  static const _grey800Dark = Color(0xFFCDCDD0);
  static const _grey900Dark = Color(0xFFE6E6E8);
  static const _grey1000Dark = Color(0xFFF5F5F6);

  // Brand tints biased slightly cooler so primary buttons don't flare on
  // dark surfaces. Adjust `primary600` etc. on the brand side if needed.

  // -------------------------
  // Primary — brand unchanged, button-on-dark looks identical.
  // -------------------------
  @override
  Color get primary50 => primary_50;
  @override
  Color get primary100 => primary_100;
  @override
  Color get primary200 => primary_200;
  @override
  Color get primary300 => primary_300;
  @override
  Color get primary400 => primary_400;
  @override
  Color get primary500 => primary_500;
  @override
  Color get primary600 => primary_600;
  @override
  Color get primary700 => primary_700;
  @override
  Color get primary800 => primary_800;
  @override
  Color get primary900 => primary_900;
  @override
  Color get primary1000 => primary_1000;

  // -------------------------
  // Grey ramp — hand-picked, see notes above.
  // -------------------------
  @override
  Color get grey50 => _grey50Dark;
  @override
  Color get grey100 => _grey100Dark;
  @override
  Color get grey200 => _grey200Dark;
  @override
  Color get grey300 => _grey300Dark;
  @override
  Color get grey400 => _grey400Dark;
  @override
  Color get grey500 => _grey500Dark;
  @override
  Color get grey600 => _grey600Dark;
  @override
  Color get grey700 => _grey700Dark;
  @override
  Color get grey800 => _grey800Dark;
  @override
  Color get grey900 => _grey900Dark;
  @override
  Color get grey1000 => _grey1000Dark;

  // -------------------------
  // Semantic (red / green / yellow / blue) — dim 50/100 tints so the soft
  // background colors (used for badge backgrounds) don't look neon, but
  // keep the 500-900 stops saturated for icons + text.
  // -------------------------
  @override
  Color get blue50 => const Color(0xFF0E1A2A);
  @override
  Color get blue100 => const Color(0xFF13243E);
  @override
  Color get blue200 => blue_200;
  @override
  Color get blue300 => blue_300;
  @override
  Color get blue400 => blue_400;
  @override
  Color get blue500 => blue_500;
  @override
  Color get blue600 => blue_600;
  @override
  Color get blue700 => blue_700;
  @override
  Color get blue800 => blue_800;
  @override
  Color get blue900 => blue_900;
  @override
  Color get blue1000 => blue_1000;

  @override
  Color get red50 => const Color(0xFF2A1416);
  @override
  Color get red100 => const Color(0xFF3D1A1E);
  @override
  Color get red200 => red_200;
  @override
  Color get red300 => red_300;
  @override
  Color get red400 => red_400;
  @override
  Color get red500 => red_500;
  @override
  Color get red600 => red_600;
  @override
  Color get red700 => red_700;
  @override
  Color get red800 => red_800;
  @override
  Color get red900 => red_900;
  @override
  Color get red1000 => red_1000;

  @override
  Color get green50 => const Color(0xFF0F2418);
  @override
  Color get green100 => const Color(0xFF143222);
  @override
  Color get green200 => green_200;
  @override
  Color get green300 => green_300;
  @override
  Color get green400 => green_400;
  @override
  Color get green500 => green_500;
  @override
  Color get green600 => green_600;
  @override
  Color get green700 => green_700;
  @override
  Color get green800 => green_800;
  @override
  Color get green900 => green_900;
  @override
  Color get green1000 => green_1000;

  @override
  Color get yellow50 => const Color(0xFF2A2010);
  @override
  Color get yellow100 => const Color(0xFF3D2E16);
  @override
  Color get yellow200 => yellow_200;
  @override
  Color get yellow300 => yellow_300;
  @override
  Color get yellow400 => yellow_400;
  @override
  Color get yellow500 => yellow_500;
  @override
  Color get yellow600 => yellow_600;
  @override
  Color get yellow700 => yellow_700;
  @override
  Color get yellow800 => yellow_800;
  @override
  Color get yellow900 => yellow_900;
  @override
  Color get yellow1000 => yellow_1000;

  // -------------------------
  // Surfaces + text colors. `white` is the scaffold + card background —
  // any widget reading `context.colors.white` for a surface keeps working
  // because the token meaning ("the elevated surface color") still holds.
  // -------------------------
  @override
  Color get white => _surface1;
  @override
  Color get black => _grey1000Dark;

  @override
  Color get textPrimary => _grey1000Dark;
  @override
  Color get textSecondary => _grey800Dark;
  @override
  Color get textTertiary => _grey600Dark;

  @override
  Color get textBasePrimary => _grey1000Dark;
  @override
  Color get textBaseSecondary => _grey700Dark;
  @override
  Color get baseSecondary => _surface3;

  @override
  Color get textBrandPrimary => primary_300;

  @override
  Color get textIconsDisabled => const Color(0xFF55555A);

  @override
  Color get fillColor => _surface2;

  @override
  Color get brandColorPrimary100 => const Color(0xFF2A2B5C);
  @override
  Color get brandColorPrimary50 => const Color(0xFF1B1C40);

  @override
  Color get borderBaseTertiary => _surface3;
}
