part of '../app_theme.dart';

@immutable
class _LightThemeGradients extends BaseGradients with _AppColors {
  @override
  Gradient primary = const LinearGradient(
    colors: [Color(0xFF2C1D23), Color(0xFF2C161D)],
  );
  @override
  Gradient accent = const LinearGradient(
    colors: [Color(0xFF33323D), Color(0xFF141424)],
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
  );

  @override
  Gradient background = const LinearGradient(colors: []);

  @override
  final Gradient button = const LinearGradient(colors: []);

  @override
  Gradient card = const LinearGradient(
    colors: [Color(0xFF241F25), Color(0xFF18181D)],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.topEnd,
  );

  @override
  Gradient divider = const LinearGradient(
    colors: [Color(0xFF1E1E24), Color(0xFF18181D)],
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
