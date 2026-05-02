import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/core/di/injection_container.dart';
import 'package:starterkit/src/features/payments/data/repositories/payments_repository.dart';
import 'package:starterkit/src/features/payments/data/sources/payments_api.dart';

final paymentsApiProvider = Provider<PaymentsApi>(
  (ref) => PaymentsApi(ref.watch(dioClientProvider)),
);

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  (ref) => PaymentsRepository(ref.watch(paymentsApiProvider)),
);
