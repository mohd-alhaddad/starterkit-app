import 'package:starterkit_mobile/src/core/services/location_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'location_provider.g.dart';

@riverpod
ILocationService locationService(Ref ref) {
  return LocationService();
}
