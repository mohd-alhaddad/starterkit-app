import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/features/legal/data/repositories/legal_repository.dart';
import 'package:starterkit_mobile/src/features/legal/data/sources/legal_api.dart';

final legalApiProvider = Provider<LegalApi>(
  (ref) => LegalApi(ref.watch(dioClientProvider)),
);

final legalRepositoryProvider = Provider<LegalRepository>(
  (ref) => LegalRepository(
    ref.watch(legalApiProvider),
    ref.watch(localStorageProvider),
  ),
);
