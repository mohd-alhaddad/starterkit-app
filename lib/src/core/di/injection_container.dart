import 'package:dio/dio.dart';
import 'package:starterkit_mobile/env/env.dart';
import 'package:starterkit_mobile/src/core/local/local_secure_storage.dart';
import 'package:starterkit_mobile/src/core/local/local_storage.dart';
import 'package:starterkit_mobile/src/core/network/dio/api_keys.dart';
import 'package:starterkit_mobile/src/core/network/dio/dio_add_token_interceptor.dart';
import 'package:starterkit_mobile/src/core/network/dio/dio_logging_interceptor.dart';
import 'package:starterkit_mobile/src/core/services/encryption/encryption_service.dart';
import 'package:starterkit_mobile/src/core/services/file_cache_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'injection_container.g.dart';

@riverpod
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError();

@riverpod
LocalStorage localStorage(Ref ref) =>
    LocalStorage(preferences: ref.read(sharedPreferencesProvider));

@riverpod
EncryptionService encryptionService(Ref ref) => EncryptionService();

@riverpod
LocalSecureStorage localSecureStorage(Ref ref) => LocalSecureStorage(
  localStorage: ref.read(localStorageProvider),
  encryptionService: ref.read(encryptionServiceProvider),
);

@Riverpod(keepAlive: true)
FileCacheService fileCacheService(Ref ref) =>  FileCacheService(ref.watch(dioClientProvider));


@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio();
  dio.options.baseUrl = Env.BASE_URL;
  dio.options.sendTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.headers = {ApiKeys.accept: ApiKeys.applicationJson};
  dio.interceptors.addAll([
    AuthTokenInterceptor(ref, dio),
    // Sanitized logger — redacts Authorization / refresh_token / password fields.
    // Auto-silenced in release; flip `enableInRelease: true` for a noisy staging build.
    DioLoggingInterceptor(),
  ]);

  return dio;
}
