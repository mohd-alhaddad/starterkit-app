import 'package:starterkit_mobile/src/core/services/biometric_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'biometric_provider.g.dart';

@riverpod
BiometricService biometricService(Ref ref) => BiometricService();
