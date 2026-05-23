import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:starterkit_mobile/gen/fonts.gen.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'colors/app_colors.dart';

part 'colors/base_colors.dart';

part 'colors/light_theme_colors.dart';

part 'colors/dark_theme_colors.dart';

part 'corners/app_corners.dart';

part 'corners/base_corners.dart';

part 'corners/mobile_corners.dart';

part 'gradients/base_gradients.dart';

part 'gradients/light_theme_gradients.dart';

part 'gradients/dark_theme_gradients.dart';

part 'spaces/app_spaces.dart';

part 'spaces/base_spaces.dart';

part 'spaces/mobile_spaces.dart';

part 'text_styles/base_text_style.dart';

part 'text_styles/mobile_text_style.dart';

@immutable
class AppTheme {
  /// [brightness] picks which palette + gradients to mount. Pass
  /// `Brightness.light` (default) or `Brightness.dark`.
  AppTheme({Brightness brightness = Brightness.light}) {
    initializeDateFormatting();
    textStyle = _MobileTextStyle();
    if (brightness == Brightness.dark) {
      colors = _DarkThemeColors();
      gradients = _DarkThemeGradients();
      lightBrightness = false;
    } else {
      colors = _LightThemeColors();
      gradients = _LightThemeGradients();
      lightBrightness = true;
    }
    corners = _MobileCorners();
    spaces = _MobileSpaces();
    _brightness = brightness;
  }

  /// Convenience aliases so call sites read clearly.
  factory AppTheme.light() => AppTheme(brightness: Brightness.light);
  factory AppTheme.dark() => AppTheme(brightness: Brightness.dark);

  late final BaseTextStyle textStyle;
  late final BaseColors colors;
  late final BaseGradients gradients;
  late final BaseCorners corners;
  late final BaseSpaces spaces;
  late final bool lightBrightness;
  late final Brightness _brightness;

  ThemeData get themeData => ThemeData(
    fontFamily: FontFamily.expoArabic,
    brightness: _brightness,
    // Scaffold sits one notch darker than `colors.white` (which is the
    // elevated-card color) in dark mode, giving free elevation hints
    // without per-widget tweaks. Light mode keeps a pure-white scaffold.
    scaffoldBackgroundColor: _brightness == Brightness.dark
        ? const Color(0xFF0F0F11)
        : colors.white,
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: colors.grey50),
    extensions: [
      SkeletonizerConfigData(
        effect: ShimmerEffect(
          baseColor: colors.grey100,
          highlightColor: colors.grey50,
          end: AlignmentDirectional.centerStart,
          begin: AlignmentDirectional.centerEnd,
          duration: const Duration(milliseconds: 1100),
        ),
        containersColor: colors.grey100,
        textBorderRadius: TextBoneBorderRadius(BorderRadius.all(corners.full)),
      ),
    ],
    colorScheme: ColorScheme.fromSeed(
      seedColor: colors.primary500,
      brightness: _brightness,
      primary: colors.primary500,
      onPrimary: colors.white,
      secondary: colors.primary600,
      onSecondary: colors.white,
      surface: colors.white,
      error: colors.red600,
    ),

    /// Add other colors based on appTheme
    dividerTheme: const DividerThemeData(thickness: 0.5),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.primary600,
      selectionColor: colors.primary100,
      selectionHandleColor: colors.primary500,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
      errorBorder: InputBorder.none,
    ),
    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(corners.xs)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) return colors.grey300;
        if (states.contains(WidgetState.selected)) return colors.white;
        return colors.grey50;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) return colors.grey200;
        if (states.contains(WidgetState.selected)) return colors.primary500;
        return colors.grey300;
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) return colors.primary500;
        return colors.grey300;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) return colors.primary500;
        return null;
      }),
      checkColor: WidgetStateProperty.all(colors.white),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) return colors.primary500;
        return colors.grey400;
      }),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colors.primary500,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colors.primary500,
      foregroundColor: colors.white,
    ),
    // Define other theme properties
  );
}
