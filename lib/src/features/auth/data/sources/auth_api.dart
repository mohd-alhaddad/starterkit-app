import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/user.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('register')
  Future<ApiResponse<dynamic>> register(@Body() RegisterRequest request);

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

  /// Multipart avatar upload — backend stores it on the public disk and
  /// returns the refreshed [User] with `avatar_url`.
  @POST('me/avatar')
  @MultiPart()
  Future<ApiResponse<User>> uploadAvatar(@Part(name: 'file') File file);

  @POST('me/password')
  Future<ApiResponse<dynamic>> changePassword(
    @Body() ChangePasswordRequest request,
  );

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

  /// Consume a signed email-verification link. The backend's signed
  /// middleware requires the query params (`signature`, `expires`) to be
  /// forwarded exactly as they arrived in the email.
  @POST('email/verify/{id}/{hash}')
  Future<ApiResponse<dynamic>> verifyEmail(
    @Path('id') String id,
    @Path('hash') String hash, {
    @Query('signature') required String signature,
    @Query('expires') required String expires,
  });

  /// Self-service account deletion. Server wipes tokens + the user row.
  @DELETE('me')
  Future<ApiResponse<dynamic>> deleteAccount();
}
