import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/repositories/dashboard_repository.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/sources/dashboard_api.dart';

final dashboardApiProvider = Provider<DashboardApi>(
  (ref) => DashboardApi(ref.watch(dioClientProvider)),
);

final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => DashboardRepository(ref.watch(dashboardApiProvider)),
);
