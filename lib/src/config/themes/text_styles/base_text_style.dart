part of '../app_theme.dart';

mixin _TextStyle implements BaseTextStyle {
  TextStyle createTextStyle({
    required double fontSize,
    FontWeight? fontWeight,
  }) {
    return TextStyle(
      fontSize: fontSize.h,
      fontWeight: fontWeight,
      fontFamily: FontFamily.expoArabic,
    );
  }
}

/// Abstract class defining various text styles.
abstract class BaseTextStyle {
  /// Example: `fontSize: 30`, `fontWeight: w700`
  TextStyle get displayXLgBold30;

  /// Example: `fontSize: 20`, `fontWeight: w700`
  TextStyle get displayXLgBold20;


  /// Example: `fontSize: 20`, `fontWeight: w700`
  TextStyle get displayXLgBold24;

  /// Example: `fontSize: 24`, `fontWeight: w400`
  TextStyle get displayXLgMedium24;


  /// Example: `fontSize: 20`, `fontWeight: w400`
  TextStyle get displayXLgMedium20;

  /// Example: `fontSize: 18`, `fontWeight: w700`
  TextStyle get displayLgBold18;

  /// Example: `fontSize: 18`, `fontWeight: w400`
  TextStyle get displayLgMedium18;

  /// Example: `fontSize: 18`, `fontWeight: w300`
  TextStyle get displayLgLight18;

  /// Example: `fontSize: 16`, `fontWeight: w500`
  TextStyle get bodyMdMedium16;

  /// Example: `fontSize: 16`, `fontWeight: w400`
  TextStyle get bodyMdRegular16;

  /// Example: `fontSize: 14`, `fontWeight: w500`
  TextStyle get bodyMdMedium14;

  /// Example: `fontSize: 14`, `fontWeight: w400`
  TextStyle get bodyMdRegular14;

  /// Example: `fontSize: 12`, `fontWeight: w500`
  TextStyle get bodySmMedium12;

  /// Example: `fontSize: 12`, `fontWeight: w400`
  TextStyle get bodySmRegular12;

  /// Example: `fontSize: 10`, `fontWeight: w700`
  TextStyle get bodyXSmBold10;

  /// Example: `fontSize: 10`, `fontWeight: w500`
  TextStyle get bodyLSmMedium10;

  /// Example: `fontSize: 10`, `fontWeight: w400`
  TextStyle get bodyXSmRegular10;
}
