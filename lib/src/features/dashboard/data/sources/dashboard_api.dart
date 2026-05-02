import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/features/dashboard/data/models/dashboard_data.dart';

part 'dashboard_api.g.dart';

@RestApi()
abstract class DashboardApi {
  factory DashboardApi(Dio dio, {String baseUrl}) = _DashboardApi;

  @GET('me/dashboard')
  Future<ApiResponse<DashboardData>> getDashboard();
}
