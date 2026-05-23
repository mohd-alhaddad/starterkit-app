import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/models/dashboard_data.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/sources/dashboard_api.dart';

class DashboardRepository {
  DashboardRepository(this._api);

  final DashboardApi _api;

  Future<Either<Failure, DashboardData>> get() async {
    final either = await Either.tryFailure(_api.getSummary);
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }
}
