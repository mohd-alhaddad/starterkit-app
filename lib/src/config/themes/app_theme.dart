import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:starterkit/gen/fonts.gen.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'colors/app_colors.dart';

part 'colors/base_colors.dart';

part 'colors/light_theme_colors.dart';

part 'corners/app_corners.dart';

part 'corners/base_corners.dart';

part 'corners/mobile_corners.dart';

part 'gradients/base_gradients.dart';

part 'gradients/light_theme_gradients.dart';

part 'spaces/app_spaces.dart';

part 'spaces/base_spaces.dart';

part 'spaces/mobile_spaces.dart';

part 'text_styles/base_text_style.dart';

part 'text_styles/mobile_text_style.dart';

@immutable
class AppTheme {
  AppTheme() {
    initializeDateFormatting();
    textStyle = _MobileTextStyle();
    colors = _LightThemeColors();
    lightBrightness = true;
    gradients = _LightThemeGradients();
    corners = _MobileCorners();
    spaces = _MobileSpaces();
  }

  late final BaseTextStyle textStyle;
  late final BaseColors colors;
  late final BaseGradients gradients;
  late final BaseCorners corners;
  late final BaseSpaces spaces;
  late final bool lightBrightness;

  ThemeData get themeData => ThemeData(
    fontFamily: FontFamily.expoArabic,
    brightness: Brightness.light,
    scaffoldBackgroundColor: colors.white,
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: colors.grey50),
    extensions: [
      SkeletonizerConfigData.dark(
        effect: const ShimmerEffect(
          end: AlignmentDirectional.centerStart,
          begin: AlignmentDirectional.centerEnd,
          duration: Duration(milliseconds: 1000),
        ),
        containersColor: const Color(0xFF1F1F1F),
        textBorderRadius: TextBoneBorderRadius(BorderRadius.all(corners.full)),
      ),
    ],
    colorScheme: const ColorScheme.light(),

    /// Add other colors based on appTheme
    dividerTheme: const DividerThemeData(thickness: 0.5),
    textSelectionTheme: const TextSelectionThemeData(),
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
    // Define other theme properties
  );
}
