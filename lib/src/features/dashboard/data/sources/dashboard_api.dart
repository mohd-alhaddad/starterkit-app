import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/models/dashboard_data.dart';

part 'dashboard_api.g.dart';

@RestApi()
abstract class DashboardApi {
  factory DashboardApi(Dio dio, {String baseUrl}) = _DashboardApi;

  /// GET /v1/dashboard/summary — see DashboardController::summary().
  @GET('dashboard/summary')
  Future<ApiResponse<DashboardData>> getSummary();
}
