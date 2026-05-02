import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('register')
  Future<ApiResponse<dynamic>> register(
    @Body() RegisterRequest request,
  );

  @POST('login')
  Future<ApiResponse<dynamic>> login(@Body() LoginRequest request);

  @POST('refresh')
  Future<ApiResponse<dynamic>> refreshToken(
    @Body() RefreshTokenRequest request,
  );

  @POST('logout')
  Future<ApiResponse<dynamic>> logout();

  @GET('me')
  Future<ApiResponse<User>> getMe();

  @PUT('me')
  Future<ApiResponse<User>> updateMe(@Body() UpdateMeRequest request);

  @POST('forgot-password')
  Future<ApiResponse<dynamic>> forgotPassword(
    @Body() ForgotPasswordRequest request,
  );

  @POST('reset-password')
  Future<ApiResponse<dynamic>> resetPassword(
    @Body() ResetPasswordRequest request,
  );

  @POST('email/resend')
  Future<ApiResponse<dynamic>> resendVerificationEmail(
    @Body() Map<String, dynamic> body,
  );
}
