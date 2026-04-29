import 'package:starterkit/src/core/either/either.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/core/services/device_service.dart';
import 'package:starterkit/src/features/auth/data/local/auth_local_secure_storage.dart';
import 'package:starterkit/src/features/auth/data/local/auth_local_storage.dart';
import 'package:starterkit/src/features/auth/data/models/jwt.dart';
import 'package:starterkit/src/features/auth/data/models/location_model.dart';
import 'package:starterkit/src/features/auth/data/models/session.dart';
import 'package:starterkit/src/features/auth/data/models/shift.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/auth/data/sources/auth_api.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:uuid/uuid.dart';

abstract class AuthRepository {
  Future<Either<Failure, ApiResponse<Session?>>> login(LoginRequest request);

  Future<Either<Failure, Jwt>> refreshToken(RefreshTokenRequest request);

  Future<Session?>? getLocalSession();

  Future<void> updateLocalSession(Session session);

  Future<String?> getInstallationId();

  Future<void> logout();

  Future<Either<Failure, LocationModel>> getLocation(int locationCode);

  Future<Either<Failure, Shift>> getShift(int shiftId);

  Future<Either<Failure, User>> getEmployee(int id);
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authApi, this._authLocalStorage, this._authLocalSecureStorage);

  final AuthApi _authApi;
  final AuthLocalStorage _authLocalStorage;
  final AuthLocalSecureStorage _authLocalSecureStorage;

  @override
  Future<Either<Failure, ApiResponse<Session?>>> login(LoginRequest request) async {
    final either = await Either.tryFailure(() => _authApi.login(request));
    if (either.isRight && either.right.data != null) {
      _authLocalSecureStorage.insertSession(either.right.data!);
    }
    return either;
  }

  @override
  Future<Either<Failure, Jwt>> refreshToken(RefreshTokenRequest request) async {
    final either = await Either.tryFailure(() => _authApi.refreshToken(request));
    return either;
  }

  @override
  Future<Session?>? getLocalSession() async {
    final either = await Either.tryFailure(_authLocalSecureStorage.getSession);
    if (either.isRight) {
      return either.right;
    }
    return null;
  }

  @override
  Future<String?> getInstallationId() async {
    final localInstallationId = await _authLocalSecureStorage.getInstallationId();
    if (localInstallationId != null) {
      return localInstallationId;
    }

    final deviceService = DeviceService();
    final newInstallationId = await deviceService.getUniqueDeviceId();

    await _authLocalSecureStorage.insertInstallationId(newInstallationId);
    return newInstallationId;
  }

  @override
  Future<void> updateLocalSession(Session session) async {
    await _authLocalSecureStorage.insertSession(session);
  }

  @override
  Future<void> logout() async => _authLocalSecureStorage.deleteSession();

  @override
  Future<Either<Failure, LocationModel>> getLocation(int locationCode) async {
    final either = await Either.tryFailure(() => _authApi.getLocation(locationCode));
    return either;
  }

  @override
  Future<Either<Failure, Shift>> getShift(int shiftId) async {
    final either = await Either.tryFailure(() => _authApi.getShift(shiftId));
    return either;
  }

  @override
  Future<Either<Failure, User>> getEmployee(int id) async {
    final either = await Either.tryFailure(() => _authApi.getEmployee(id));
    return either;
  }
}
