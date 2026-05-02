import 'package:starterkit/src/core/either/either.dart';
import 'package:starterkit/src/core/models/paginated_data.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_resource.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_summary.dart';
import 'package:starterkit/src/features/contributions/data/models/create_contribution_request.dart';
import 'package:starterkit/src/features/contributions/data/sources/contributions_api.dart';

class ContributionsRepository {
  ContributionsRepository(this._api);

  final ContributionsApi _api;

  Future<Either<Failure, PaginatedData<ContributionSummary>>> list({
    String? visibility,
    String? mine,
    String? status,
    String? search,
    String? sort,
    int? page,
  }) async {
    final either = await Either.tryFailure(
      () => _api.list(
        visibility: visibility,
        mine: mine,
        status: status,
        search: search,
        sort: sort,
        page: page,
      ),
    );
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) {
      return Left(Failure.error(r.message));
    }
    return Right(
      PaginatedData<ContributionSummary>.fromJson(
        r.data,
        (json) => ContributionSummary.fromJson(json! as Map<String, dynamic>),
      ),
    );
  }

  Future<Either<Failure, ContributionResource>> create(
    CreateContributionRequest request,
  ) async {
    final either = await Either.tryFailure(() => _api.create(request));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, ContributionResource>> getOne(int id) async {
    final either = await Either.tryFailure(() => _api.getOne(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, ContributionResource>> close(int id) async {
    final either = await Either.tryFailure(() => _api.close(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, ContributionResource>> resolveQr(String code) async {
    final either = await Either.tryFailure(() => _api.resolveQr(code));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }
}
