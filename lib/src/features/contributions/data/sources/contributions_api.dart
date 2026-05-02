import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_resource.dart';
import 'package:starterkit/src/features/contributions/data/models/create_contribution_request.dart';

part 'contributions_api.g.dart';

@RestApi()
abstract class ContributionsApi {
  factory ContributionsApi(Dio dio, {String baseUrl}) = _ContributionsApi;

  @GET('contributions')
  Future<ApiResponse<dynamic>> list({
    @Query('filter[visibility]') String? visibility,
    @Query('filter[mine]') String? mine,
    @Query('filter[status]') String? status,
    @Query('search') String? search,
    @Query('sort') String? sort,
    @Query('page') int? page,
  });

  @POST('contributions')
  Future<ApiResponse<ContributionResource>> create(
    @Body() CreateContributionRequest request,
  );

  @GET('contributions/{id}')
  Future<ApiResponse<ContributionResource>> getOne(@Path('id') int id);

  @POST('contributions/{id}/close')
  Future<ApiResponse<ContributionResource>> close(@Path('id') int id);

  @DELETE('contributions/{id}')
  Future<ApiResponse<dynamic>> remove(@Path('id') int id);

  @GET('qr/{code}')
  Future<ApiResponse<ContributionResource>> resolveQr(
    @Path('code') String code,
  );
}
