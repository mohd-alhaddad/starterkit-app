import 'dart:io';

import 'package:starterkit/src/core/either/either.dart';
import 'package:starterkit/src/core/models/paginated_data.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/features/payments/data/models/payment_resource.dart';
import 'package:starterkit/src/features/payments/data/sources/payments_api.dart';

class PaymentsRepository {
  PaymentsRepository(this._api);

  final PaymentsApi _api;

  Future<Either<Failure, PaginatedData<PaymentResource>>> list({
    String? role,
    String? status,
    int? page,
  }) async {
    final either = await Either.tryFailure(
      () => _api.list(role: role, status: status, page: page),
    );
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(
      PaginatedData<PaymentResource>.fromJson(
        r.data,
        (json) => PaymentResource.fromJson(json! as Map<String, dynamic>),
      ),
    );
  }

  Future<Either<Failure, PaymentResource>> getOne(int id) async {
    final either = await Either.tryFailure(() => _api.getOne(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, PaymentResource>> create({
    required int contributionId,
    required num amount,
    required bool isAnonymous,
    String? note,
    File? evidence,
  }) async {
    final either = await Either.tryFailure(
      () => _api.create(
        contributionId,
        amount,
        isAnonymous ? 1 : 0,
        note,
        evidence,
      ),
    );
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, PaymentResource>> acknowledge(int id) async {
    final either = await Either.tryFailure(() => _api.acknowledge(id));
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, PaymentResource>> reject(int id, String reason) async {
    final either = await Either.tryFailure(
      () => _api.reject(id, {'reason': reason}),
    );
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(r.data!);
  }

  Future<Either<Failure, PaginatedData<PaymentResource>>> myAcknowledgments({
    int? page,
  }) async {
    final either = await Either.tryFailure(
      () => _api.myAcknowledgments(page: page),
    );
    if (either.isLeft) return Left(either.left);
    final r = either.right;
    if (!r.success || r.data == null) return Left(Failure.error(r.message));
    return Right(
      PaginatedData<PaymentResource>.fromJson(
        r.data,
        (json) => PaymentResource.fromJson(json! as Map<String, dynamic>),
      ),
    );
  }
}
