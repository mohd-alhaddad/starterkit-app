import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/core/models/paginated_data.dart';
import 'package:starterkit_mobile/src/features/notifications/data/models/notification_resource.dart';
import 'package:starterkit_mobile/src/features/notifications/data/repositories/notifications_repository.dart';
import 'package:starterkit_mobile/src/features/notifications/data/sources/notifications_api.dart';

final notificationsApiProvider = Provider<NotificationsApi>(
  (ref) => NotificationsApi(ref.watch(dioClientProvider)),
);

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => NotificationsRepository(ref.watch(notificationsApiProvider)),
);

final notificationsListProvider =
    FutureProvider.autoDispose<PaginatedData<NotificationResource>>((
      ref,
    ) async {
      final repo = ref.watch(notificationsRepositoryProvider);
      final either = await repo.list(page: 1);
      if (either.isLeft) throw either.left;
      return either.right;
    });

final unreadCountProvider = FutureProvider.autoDispose<int>((ref) async {
  final repo = ref.watch(notificationsRepositoryProvider);
  final either = await repo.unreadCount();
  if (either.isLeft) throw either.left;
  return either.right;
});
