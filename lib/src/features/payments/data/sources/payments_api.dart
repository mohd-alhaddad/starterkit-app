import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/features/payments/data/models/payment_resource.dart';

part 'payments_api.g.dart';

@RestApi()
abstract class PaymentsApi {
  factory PaymentsApi(Dio dio, {String baseUrl}) = _PaymentsApi;

  @GET('payments')
  Future<ApiResponse<dynamic>> list({
    @Query('filter[role]') String? role,
    @Query('filter[status]') String? status,
    @Query('page') int? page,
  });

  @GET('payments/{id}')
  Future<ApiResponse<PaymentResource>> getOne(@Path('id') int id);

  @POST('contributions/{id}/payments')
  @MultiPart()
  Future<ApiResponse<PaymentResource>> create(
    @Path('id') int contributionId,
    @Part(name: 'amount') num amount,
    @Part(name: 'is_anonymous') bool isAnonymous,
    @Part(name: 'note') String? note,
    @Part(name: 'evidence') File? evidence,
  );

  @POST('payments/{id}/acknowledge')
  Future<ApiResponse<PaymentResource>> acknowledge(@Path('id') int id);

  @POST('payments/{id}/reject')
  Future<ApiResponse<PaymentResource>> reject(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @GET('me/acknowledgments')
  Future<ApiResponse<dynamic>> myAcknowledgments({
    @Query('page') int? page,
  });
}
