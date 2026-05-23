import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/features/auth/data/local/auth_local_secure_storage.dart';
import 'package:starterkit_mobile/src/features/auth/data/local/auth_local_storage.dart';
import 'package:starterkit_mobile/src/features/auth/data/repositories/auth_repository.dart';
import 'package:starterkit_mobile/src/features/auth/data/sources/auth_api.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'di.g.dart';

// Auth API provider
@riverpod
AuthApi authApi(Ref ref) => AuthApi(ref.watch(dioClientProvider));

@riverpod
AuthLocalSecureStorage authLocalSecureStorage(Ref ref) =>
    AuthLocalSecureStorage(ref.read(localSecureStorageProvider));

@riverpod
AuthLocalStorage authLocalStorage(Ref ref) =>
    AuthLocalStorage(ref.watch(localStorageProvider));

// Auth repository provider
@riverpod
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
  ref.watch(authApiProvider),
  ref.watch(authLocalStorageProvider),
  ref.read(authLocalSecureStorageProvider),
);
