import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/core/models/paginated_data.dart';
import 'package:starterkit/src/features/payments/data/di/di.dart';
import 'package:starterkit/src/features/payments/data/models/payment_resource.dart';

class PaymentsFilter {
  const PaymentsFilter({this.role = 'payer', this.status});

  final String role;
  final String? status;

  PaymentsFilter copyWith({String? role, String? status}) =>
      PaymentsFilter(role: role ?? this.role, status: status ?? this.status);
}

class PaymentsFilterNotifier extends Notifier<PaymentsFilter> {
  @override
  PaymentsFilter build() => const PaymentsFilter();

  void update(PaymentsFilter f) => state = f;
}

final paymentsFilterStateProvider =
    NotifierProvider<PaymentsFilterNotifier, PaymentsFilter>(
  PaymentsFilterNotifier.new,
);

final paymentsListProvider =
    FutureProvider.autoDispose<PaginatedData<PaymentResource>>((ref) async {
  final filter = ref.watch(paymentsFilterStateProvider);
  final repo = ref.watch(paymentsRepositoryProvider);
  final either = await repo.list(role: filter.role, status: filter.status);
  if (either.isLeft) throw either.left;
  return either.right;
});

final paymentDetailProvider =
    FutureProvider.autoDispose.family<PaymentResource, int>((ref, id) async {
  final repo = ref.watch(paymentsRepositoryProvider);
  final either = await repo.getOne(id);
  if (either.isLeft) throw either.left;
  return either.right;
});

final myAcknowledgmentsProvider =
    FutureProvider.autoDispose<PaginatedData<PaymentResource>>((ref) async {
  final repo = ref.watch(paymentsRepositoryProvider);
  final either = await repo.myAcknowledgments();
  if (either.isLeft) throw either.left;
  return either.right;
});
