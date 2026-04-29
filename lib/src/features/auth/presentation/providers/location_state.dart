import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/either/either.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/providers/connectivity_provider.dart';
import 'package:starterkit/src/core/providers/location_provider.dart';
import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/data/models/location_model.dart';
import 'package:starterkit/src/features/auth/domain/entities/checkin_error.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'location_state.g.dart';

@Riverpod(keepAlive: true)
class LocationState extends _$LocationState {
  @override
  Future<LocationModel?> build() async {
    ref.watch(connectivityStatusProvider);

    final session = ref.watch(sessionStateProvider);
    if (session?.employee.locationCode != null) {
      final authRepository = ref.read(authRepositoryProvider);
      final either = await authRepository.getLocation(session!.employee.locationCode!);
      if (either.isRight) {
        return either.right;
      }
      throw either.left;
    }
    return null;
  }

  /// Checks if a given [userLocation] is within [radiusInMeters] of a [center] point.
  ///
  /// Uses the Haversine formula to calculate the distance between two latitude/longitude
  /// coordinates on Earth.
  ///
  /// Returns `true` if the distance between [userLocation] and [center] is less than
  /// or equal to [radiusInMeters], otherwise returns `false`.
  ///
  /// Example:
  /// ```dart
  /// LatLng userLocation = LatLng(37.427961, -122.085749);
  /// LatLng allowedCenter = LatLng(37.432962, -122.088323);
  /// double allowedRadius = 500; // in meters
  ///
  /// bool isInside = isWithinAllowedArea(userLocation, allowedCenter, allowedRadius);
  /// print(isInside); // true or false
  /// ```
  ///
  Future<Either<ActionError, bool>> isWithinAllowedArea() async {
    final locationModel = state.data;
    if (locationModel == null) {
      return Left(ActionError(message: LocaleKeys.something_went_wrong.tr()));
    }

    final center = LatLng(
      double.tryParse(locationModel.latitude ?? '0') ?? 0,
      double.tryParse(locationModel.longitude ?? '0') ?? 0,
    );

    final radiusInMeters = locationModel.allowedSpace ?? 0;

    /// for test
    // final center = LatLng(37.42200, -122.08400);
    // final userLocation = LatLng(37.42200, -122.08300);qHOKbJkTwV

    final locationService = ref.read(locationServiceProvider);

    final either = await locationService.getCurrentPosition();

    if (either.isLeft) {
      return Left(either.left);
    } else {
      final userPosition = either.right;
      final distance = _calculateDistanceInMeters(LatLng(userPosition.latitude, userPosition.longitude), center);

      final isInside = distance <= radiusInMeters;
      if (isInside) {
        return const Right(true);
      } else {
        return Left(ActionError(message: LocaleKeys.out_of_location.tr()));
      }
    }
  }

  /// Calculates the distance in meters between two [LatLng] points using the Haversine formula.
  double _calculateDistanceInMeters(LatLng point1, LatLng point2) {
    const double earthRadius = 6371000; // meters

    final dLat = _degreesToRadians(point2.latitude - point1.latitude);
    final dLon = _degreesToRadians(point2.longitude - point1.longitude);

    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(point1.latitude)) *
            cos(_degreesToRadians(point2.latitude)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  /// Converts degrees to radians.
  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }
}
