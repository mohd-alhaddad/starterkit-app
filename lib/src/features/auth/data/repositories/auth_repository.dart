import 'dart:io';

import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/core/services/device_service.dart';
import 'package:starterkit_mobile/src/features/auth/data/local/auth_local_secure_storage.dart';
import 'package:starterkit_mobile/src/features/auth/data/local/auth_local_storage.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/jwt.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/session.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/user.dart';
import 'package:starterkit_mobile/src/features/auth/data/sources/auth_api.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';

abstract class AuthRepository {
  Future<Either<Failure, Session>> login(LoginRequest request);

  Future<Either<Failure, Session>> register(RegisterRequest request);

  Future<Either<Failure, Jwt>> refreshToken(String refreshToken);

  Future<Session?>? getLocalSession();

  Future<void> updateLocalSession(Session session);

  Future<String?> getInstallationId();

  Future<void> logout();

  Future<Either<Failure, User>> fetchMe();

  Future<Either<Failure, User>> updateMe(UpdateMeRequest request);

  /// Upload (or replace) the signed-in user's avatar. Server returns the
  /// refreshed [User] with `avatar_url` populated.
  Future<Either<Failure, User>> uploadAvatar(File file);

  Future<Either<Failure, ApiResponse<dynamic>>> forgotPassword(
    ForgotPasswordRequest request,
  );

  Future<Either<Failure, ApiResponse<dynamic>>> resetPassword(
    ResetPasswordRequest request,
  );

  Future<Either<Failure, ApiResponse<dynamic>>> changePassword(
    ChangePasswordRequest request,
  );

  Future<bool> resendVerificationEmail(String email);

  /// DELETE /me — server-side account deletion + local secure-storage wipe.
  /// Returns the API's success message on the right; an error on the left.
  Future<Either<Failure, String>> deleteAccount();
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._authApi,
    this._authLocalStorage,
    this._authLocalSecureStorage,
  );

  final AuthApi _authApi;
  // ignore: unused_field
  final AuthLocalStorage _authLocalStorage;
  final AuthLocalSecureStorage _authLocalSecureStorage;

  Session _sessionFromAuthData(Map<String, dynamic> data) {
    return Session.fromAuthResponse(data);
  }

  @override
  Future<Either<Failure, Session>> login(LoginRequest request) async {
    final either = await Either.tryFailure(() => _authApi.login(request));
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    final session = _sessionFromAuthData(response.data! as Map<String, dynamic>);
    await _authLocalSecureStorage.insertSession(session);
    return Right(session);
  }

  @override
  Future<Either<Failure, Session>> register(RegisterRequest request) async {
    final either = await Either.tryFailure(() => _authApi.register(request));
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    final session = _sessionFromAuthData(response.data! as Map<String, dynamic>);
    await _authLocalSecureStorage.insertSession(session);
    return Right(session);
  }

  @override
  Future<Either<Failure, Jwt>> refreshToken(String refreshToken) async {
    final either = await Either.tryFailure(
      () => _authApi.refreshToken(RefreshTokenRequest(refreshToken: refreshToken)),
    );
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    return Right(Jwt.fromJson(response.data! as Map<String, dynamic>));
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
    final localInstallationId = await _authLocalSecureStorage
        .getInstallationId();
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
  Future<void> logout() async {
    await Either.tryFailure(_authApi.logout);
    await _authLocalSecureStorage.deleteSession();
  }

  @override
  Future<Either<Failure, User>> fetchMe() async {
    final either = await Either.tryFailure(_authApi.getMe);
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    return Right(response.data!);
  }

  @override
  Future<Either<Failure, User>> updateMe(UpdateMeRequest request) async {
    final either = await Either.tryFailure(() => _authApi.updateMe(request));
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    return Right(response.data!);
  }

  @override
  Future<Either<Failure, User>> uploadAvatar(File file) async {
    final either = await Either.tryFailure(() => _authApi.uploadAvatar(file));
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    return Right(response.data!);
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> forgotPassword(
    ForgotPasswordRequest request,
  ) async {
    return Either.tryFailure(() => _authApi.forgotPassword(request));
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> resetPassword(
    ResetPasswordRequest request,
  ) async {
    return Either.tryFailure(() => _authApi.resetPassword(request));
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> changePassword(
    ChangePasswordRequest request,
  ) async {
    return Either.tryFailure(() => _authApi.changePassword(request));
  }

  @override
  Future<bool> resendVerificationEmail(String email) async {
    final either = await Either.tryFailure(
      () => _authApi.resendVerificationEmail({'email': email}),
    );
    return either.isRight && either.right.success;
  }

  @override
  Future<Either<Failure, String>> deleteAccount() async {
    final either = await Either.tryFailure(_authApi.deleteAccount);
    if (either.isLeft) return Left(either.left);
    final response = either.right;
    if (!response.success) return Left(Failure.error(response.message));
    // Wipe local session/secure-storage so a stale token can't be replayed
    // even though the server has already invalidated it.
    await _authLocalSecureStorage.deleteSession();
    return Right(response.message);
  }
}
