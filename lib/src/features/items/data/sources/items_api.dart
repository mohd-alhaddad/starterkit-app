import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/features/items/data/models/item.dart';
import 'package:starterkit_mobile/src/features/items/domain/entities/item_requests.dart';

part 'items_api.g.dart';

@RestApi()
abstract class ItemsApi {
  factory ItemsApi(Dio dio, {String baseUrl}) = _ItemsApi;

  /// GET /v1/items?page=N&q=… — Laravel paginator behind the ApiResponse
  /// trait. Backend reads `?q=` for free-text search across name/description
  /// when wired via the filter pipeline.
  @GET('items')
  Future<ApiResponse<List<Item>>> list({
    @Query('page') int page = 1,
    @Query('per_page') int? perPage,
    @Query('q') String? q,
  });

  @GET('items/{id}')
  Future<ApiResponse<Item>> show(@Path('id') int id);

  @POST('items')
  Future<ApiResponse<Item>> create(@Body() ItemUpsertRequest request);

  @PUT('items/{id}')
  Future<ApiResponse<Item>> update(
    @Path('id') int id,
    @Body() ItemUpsertRequest request,
  );

  @DELETE('items/{id}')
  Future<ApiResponse<dynamic>> destroy(@Path('id') int id);
}
