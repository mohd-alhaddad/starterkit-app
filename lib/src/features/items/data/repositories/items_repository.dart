import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/features/items/data/models/item.dart';
import 'package:starterkit_mobile/src/features/items/data/sources/items_api.dart';
import 'package:starterkit_mobile/src/features/items/domain/entities/item_requests.dart';

class ItemsRepository {
  ItemsRepository(this._api);

  final ItemsApi _api;

  /// Returns the raw [ApiResponse] so `PaginatedListView` can read both
  /// `data` and `meta` straight through. Anything that goes wrong throws and
  /// the list widget surfaces it via its own error state.
  Future<ApiResponse<List<Item>>> list({
    int page = 1,
    int? perPage,
    String? q,
  }) {
    return _api.list(page: page, perPage: perPage, q: q);
  }

  Future<Either<Failure, Item>> show(int id) async {
    final either = await Either.tryFailure(() => _api.show(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  /// On 422, `Either._handleDioException` reads the response body and
  /// stuffs the `errors` map onto the returned [Failure] — so the form
  /// can `FormErrors.fromFailure(left)` and render field-level hints.
  Future<Either<Failure, Item>> create(ItemUpsertRequest body) async {
    final either = await Either.tryFailure(() => _api.create(body));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, Item>> update(int id, ItemUpsertRequest body) async {
    final either = await Either.tryFailure(() => _api.update(id, body));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, String>> destroy(int id) async {
    final either = await Either.tryFailure(() => _api.destroy(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success) return Left(Failure.error(r.message));
    return Right(r.message);
  }
}
