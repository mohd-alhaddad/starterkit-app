import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:geolocator/geolocator.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/services/action_error.dart';

/// Interface for Location Service
abstract class ILocationService {
  Future<Either<ActionError, Position>> getCurrentPosition();

  Future<Either<ActionError, bool>> checkAndRequestPermissions();

  /// only check permission without requesting
  Future<Either<ActionError, bool>> checkPermissions();

  Future<bool> openAppSettings();

  Future<bool> openLocationSettings();
}

/// Implementation of Location Service using geolocator
class LocationService implements ILocationService {
  @override
  Future<Either<ActionError, Position>> getCurrentPosition() async {
    final hasPermission = await checkAndRequestPermissions();
    if (hasPermission.isLeft) {
      return Left(hasPermission.left);
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 15)),
      );
      return Right(position);
    } catch (e) {
      if (e is TimeoutException) {
        return Left(ActionError(message: LocaleKeys.location_timeout.tr()));
      }
      return Left(ActionError(message: LocaleKeys.location_error_generic.tr()));
    }
  }

  @override
  Future<Either<ActionError, bool>> checkAndRequestPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Left(
        ActionError(action: ActionErrorType.locationNotEnabled, message: LocaleKeys.location_service_disabled.tr()),
      );
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Left(
          ActionError(action: ActionErrorType.locationNotAllowed, message: LocaleKeys.location_service_disabled.tr()),
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Left(
        ActionError(
          action: ActionErrorType.locationNotAllowed,
          message: LocaleKeys.location_permission_permanently_denied.tr(),
        ),
      );
    }

    return const Right(true);
  }

  @override
  Future<Either<ActionError, bool>> checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Left(
        ActionError(action: ActionErrorType.locationNotEnabled, message: LocaleKeys.location_service_disabled.tr()),
      );
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      return Left(
        ActionError(action: ActionErrorType.locationNotAllowed, message: LocaleKeys.location_service_disabled.tr()),
      );
    }

    if (permission == LocationPermission.deniedForever) {
      return Left(
        ActionError(
          action: ActionErrorType.locationNotAllowed,
          message: LocaleKeys.location_permission_permanently_denied.tr(),
        ),
      );
    }

    return const Right(true);
  }

  @override
  Future<bool> openAppSettings() async => await Geolocator.openAppSettings();

  @override
  Future<bool> openLocationSettings() async => await Geolocator.openLocationSettings();
}

/// Custom Exception for Location Service
class LocationException implements Exception {
  LocationException(this.messageKey);

  final String messageKey;

  String get localizedMessage => messageKey.tr();

  @override
  String toString() => 'LocationException: $messageKey';
}
