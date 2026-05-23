import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/models/paginated_data.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/features/notifications/data/models/notification_resource.dart';
import 'package:starterkit_mobile/src/features/notifications/data/sources/notifications_api.dart';

class NotificationsRepository {
  NotificationsRepository(this._api);

  final NotificationsApi _api;

  Future<Either<Failure, PaginatedData<NotificationResource>>> list({
    int? page,
  }) async {
    final either = await Either.tryFailure(() => _api.list(page: page));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(
      PaginatedData<NotificationResource>.fromJson(
        r.data,
        (json) => NotificationResource.fromJson(json! as Map<String, dynamic>),
      ),
    );
  }

  Future<Either<Failure, int>> unreadCount() async {
    final either = await Either.tryFailure(() => _api.unreadCount());
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    final data = r.data;
    if (data is Map<String, dynamic>) {
      final v = data['count'];
      if (v is num) return Right(v.toInt());
      if (v is String) return Right(int.tryParse(v) ?? 0);
    }
    return const Right(0);
  }

  Future<Either<Failure, void>> markRead(String id) async {
    final either = await Either.tryFailure(() => _api.markRead(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success) return Left(Failure.error(r.message));
    return const Right(null);
  }

  Future<Either<Failure, void>> markAllRead() async {
    final either = await Either.tryFailure(() => _api.markAllRead());
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success) return Left(Failure.error(r.message));
    return const Right(null);
  }
}
