import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_darwin/local_auth_darwin.dart';

/// Service for handling biometric authentication.
class BiometricService {
  BiometricService() : _localAuth = LocalAuthentication();

  final LocalAuthentication _localAuth;

  /// Checks if the device supports biometric authentication.
  Future<bool> isDeviceSupported() async {
    return _localAuth.isDeviceSupported();
  }

  /// Checks if biometrics are available and enrolled.
  Future<bool> canAuthenticate() async {
    final isSupported = await _localAuth.isDeviceSupported();
    if (!isSupported) return false;

    final canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
    final canAuthenticate =
        canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();

    return canAuthenticate;
  }

  /// Returns the list of available biometric types.
  Future<List<BiometricType>> getAvailableBiometrics() async {
    return _localAuth.getAvailableBiometrics();
  }

  /// Prompts the user for biometric authentication.
  ///
  /// Returns `true` if authentication was successful, `false` otherwise.
  /// Throws [BiometricException] on errors.
  Future<bool> authenticate({required String reason}) async {
    try {
      return await _localAuth.authenticate(
        biometricOnly: true,
        localizedReason: reason,
        authMessages: const <AuthMessages>[
          AndroidAuthMessages(),
          IOSAuthMessages(),
        ],
        persistAcrossBackgrounding: true,
      );
    } on LocalAuthException catch (e) {
      throw BiometricException.fromLocalAuthException(e);
    } on PlatformException catch (e) {
      throw BiometricException(
        LocalAuthExceptionCode.unknownError,
        e.message ?? 'Unknown Platform Error',
      );
    } catch (e) {
      throw BiometricException(
        LocalAuthExceptionCode.unknownError,
        e.toString(),
      );
    }
  }
}

/// Exception thrown when biometric authentication fails.
class BiometricException implements Exception {
  BiometricException(this.code, this.message);

  factory BiometricException.fromLocalAuthException(LocalAuthException e) {
    return BiometricException(e.code, e.description ?? 'No description provided');
  }

  final LocalAuthExceptionCode code;
  final String message;

  bool get isNotAvailable => code == LocalAuthExceptionCode.noBiometricHardware;

  bool get isNotEnrolled => code == LocalAuthExceptionCode.noBiometricsEnrolled;

  bool get isLockedOut => code == LocalAuthExceptionCode.temporaryLockout;

  bool get isPermanentlyLockedOut =>
      code == LocalAuthExceptionCode.biometricLockout;

  bool get isPasscodeNotSet => code == LocalAuthExceptionCode.noCredentialsSet;

  String get userFriendlyMessage {
    switch (code) {
      case LocalAuthExceptionCode.noBiometricsEnrolled:
        return LocaleKeys.biometric_error_no_enrolled.tr();
      case LocalAuthExceptionCode.noBiometricHardware:
        return LocaleKeys.biometric_error_no_hardware.tr();

      case LocalAuthExceptionCode.noCredentialsSet:
        return LocaleKeys.biometric_error_passcode_not_set.tr();
      case LocalAuthExceptionCode.temporaryLockout:
        return LocaleKeys.biometric_error_locked_out.tr();
      case LocalAuthExceptionCode.biometricLockout:
        return LocaleKeys.biometric_error_permanently_locked_out.tr();
      case LocalAuthExceptionCode.unknownError:
        return message.isNotEmpty ? message : LocaleKeys.biometric_error_other.tr();
      default:
        return message.isNotEmpty ? message : LocaleKeys.biometric_error_generic.tr();
    }
  }

  @override
  String toString() => 'BiometricException(${code.name}): $message';
}
