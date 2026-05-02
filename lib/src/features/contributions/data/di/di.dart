import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/core/di/injection_container.dart';
import 'package:starterkit/src/features/contributions/data/repositories/contributions_repository.dart';
import 'package:starterkit/src/features/contributions/data/sources/contributions_api.dart';

final contributionsApiProvider = Provider<ContributionsApi>(
  (ref) => ContributionsApi(ref.watch(dioClientProvider)),
);

final contributionsRepositoryProvider = Provider<ContributionsRepository>(
  (ref) => ContributionsRepository(ref.watch(contributionsApiProvider)),
);
