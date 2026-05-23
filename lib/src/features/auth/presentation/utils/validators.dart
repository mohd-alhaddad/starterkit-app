import 'package:easy_localization/easy_localization.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';

class AuthValidators {
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.phone_required.tr();
    }

    // Remove any non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    // Check if it's a valid phone number (10-15 digits)
    if (digitsOnly.length != 9) {
      return LocaleKeys.phone_invalid.tr();
    }

    return null;
  }

  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.otp_required.tr();
    }

    if (value.length != 6) {
      return LocaleKeys.otp_must_be_6_digits.tr();
    }

    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      return LocaleKeys.otp_must_be_numeric.tr();
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.email_required.tr();
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return LocaleKeys.email_invalid.tr();
    }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.field_required.tr();
    }

    if (value.length < 2) {
      return LocaleKeys.min_2_characters.tr();
    }

    return null;
  }
}
