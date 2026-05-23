import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';

part 'notifications_api.g.dart';

@RestApi()
abstract class NotificationsApi {
  factory NotificationsApi(Dio dio, {String baseUrl}) = _NotificationsApi;

  @GET('me/notifications')
  Future<ApiResponse<dynamic>> list({@Query('page') int? page});

  @GET('me/notifications/unread-count')
  Future<ApiResponse<dynamic>> unreadCount();

  @POST('me/notifications/{id}/read')
  Future<ApiResponse<dynamic>> markRead(@Path('id') String id);

  @POST('me/notifications/read-all')
  Future<ApiResponse<dynamic>> markAllRead();
}
