import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/di/di.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/models/dashboard_data.dart';

final dashboardProvider = FutureProvider.autoDispose<DashboardData>((ref) async {
  final repo = ref.watch(dashboardRepositoryProvider);
  final either = await repo.get();
  if (either.isLeft) throw either.left;
  return either.right;
});
