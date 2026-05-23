import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/features/legal/data/models/legal_document.dart';

part 'legal_api.g.dart';

/// Public legal-content endpoint. No auth required — privacy + terms must
/// be readable before signup.
@RestApi()
abstract class LegalApi {
  factory LegalApi(Dio dio, {String baseUrl}) = _LegalApi;

  /// GET /v1/legal/{slug}?locale=…
  /// Server falls back to English when the requested locale is missing.
  @GET('legal/{slug}')
  Future<ApiResponse<LegalDocument>> show(
    @Path('slug') String slug, {
    @Query('locale') String? locale,
  });
}
