part of '../app_theme.dart';

/// Dark-mode gradients. Mostly the same direction as light gradients but with
/// inverted endpoints. Tune to your brand.
@immutable
class _DarkThemeGradients extends BaseGradients with _AppColors {
  @override
  Gradient primary = const LinearGradient(
    colors: [Color(0xFF18181D), Color(0xFF0E0E14)],
  );

  @override
  Gradient accent = const LinearGradient(
    colors: [Color(0xFF1A1A24), Color(0xFF0A0A12)],
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
  );

  @override
  Gradient background = const LinearGradient(colors: []);

  @override
  final Gradient button = const LinearGradient(colors: []);

  @override
  Gradient card = const LinearGradient(
    colors: [Color(0xFF1E1E25), Color(0xFF15151B)],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.topEnd,
  );

  @override
  Gradient divider = const LinearGradient(
    colors: [Color(0xFF2A2A30), Color(0xFF1A1A20)],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.topEnd,
  );

  @override
  Gradient get footer => const LinearGradient(colors: []);

  @override
  Gradient get error => const LinearGradient(colors: []);

  @override
  Gradient header = const LinearGradient(colors: []);

  @override
  Gradient info = const LinearGradient(colors: []);

  @override
  Gradient modal = const LinearGradient(colors: []);

  @override
  Gradient overlay = const LinearGradient(colors: []);

  @override
  Gradient secondary = const LinearGradient(colors: []);

  @override
  Gradient shadow = const LinearGradient(colors: []);

  @override
  Gradient splash = const LinearGradient(colors: []);

  @override
  Gradient success = const LinearGradient(colors: []);

  @override
  Gradient tertiary = const LinearGradient(colors: []);

  @override
  Gradient text = const LinearGradient(colors: []);

  @override
  Gradient warning = const LinearGradient(colors: []);
}
