import 'package:dio/dio.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/features/auth/data/models/jwt.dart';
import 'package:starterkit/src/features/auth/data/models/location_model.dart';
import 'package:starterkit/src/features/auth/data/models/session.dart';
import 'package:starterkit/src/features/auth/data/models/shift.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('EmployeeApi/Login')
  Future<ApiResponse<Session?>> login(@Body() LoginRequest request);

  @POST('EmployeeApi/Getnewtoken')
  Future<Jwt> refreshToken(@Body() RefreshTokenRequest request);

  @GET('EmployeeApi/GetLocation')
  Future<LocationModel> getLocation(@Query('Id') int locationCode);

  @GET('EmployeeApi/GetShift')
  Future<Shift> getShift(@Query('Id') int locationCode);

  @GET('EmployeeApi/GetEmployee')
  Future<User> getEmployee(@Query('Id') int id);
}
