import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/env/env.dart';
import 'package:starterkit/src/core/network/dio/api_keys.dart';
import 'package:starterkit/src/features/auth/data/sources/auth_api.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';

class AuthTokenInterceptor extends Interceptor {
  AuthTokenInterceptor(this.ref, this.dio);

  final Ref ref;
  final Dio dio;

  Completer<bool>? _refreshCompleter;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Add token only if request is not explicitly overriding the Authorization header
    if (!options.headers.containsKey(ApiKeys.authorization)) {
      final token = _getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers[ApiKeys.authorization] = '${ApiKeys.bearer} $token';
      }
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Only handle 401 Unauthorized errors
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Don't intercept 401 on the refresh token endpoint itself to avoid infinite loops
    if (err.requestOptions.path.contains('EmployeeApi/Getnewtoken')) {
      return handler.next(err);
    }

    final refreshTokenRequest = _getRefreshTokenRequest();
    if (refreshTokenRequest == null) {
      return handler.next(err); // User not logged in or no session
    }

    // Handle concurrent refresh attempts
    if (_refreshCompleter != null) {
      final success = await _refreshCompleter!.future;
      if (success) {
        try {
          final response = await _retryRequest(err.requestOptions);
          return handler.resolve(response);
        } catch (e) {
          return handler.next(err);
        }
      } else {
        return handler.next(err);
      }
    }

    _refreshCompleter = Completer<bool>();

    final success = await _refreshToken();
    _refreshCompleter!.complete(success);
    _refreshCompleter = null;

    if (success) {
      try {
        final response = await _retryRequest(err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        return handler.next(err);
      }
    } else {
      // TODOun comment
      // Refresh failed → logout user (optional but recommended)
      // await ref.read(sessionStateProvider.notifier).logout();
      return handler.next(err);
    }
  }

  // =========================================================
  // Helpers
  // =========================================================

  String? _getAccessToken() {
    try {
      return ref.read(sessionStateProvider)?.jwt.token;
    } catch (_) {
      return null;
    }
  }

  RefreshTokenRequest? _getRefreshTokenRequest() {
    final employee = ref.read(sessionStateProvider)?.employee;
    if (employee == null) {
      return null;
    }
    return RefreshTokenRequest(
      employeecode: employee.employeeCode ?? '',
      activateCode: employee.activateCode ?? '',
    );
  }

  Future<bool> _refreshToken() async {
    try {
      final request = _getRefreshTokenRequest();
      if (request == null) return false;

      // Use a fresh Dio instance to avoid circular dependency
      final refreshDio = Dio();
      refreshDio.options.baseUrl = Env.BASE_URL;
      refreshDio.options.headers = {ApiKeys.accept: ApiKeys.applicationJson};

      final authApi = AuthApi(refreshDio);
      final sessionNotifier = ref.read(sessionStateProvider.notifier);

      final token = await authApi.refreshToken(request);
      await sessionNotifier.updateToken(token);
      return true;
    } catch (e) {
      print('refresh error error is $e');
      return false;
    }
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions options) async {
    final newToken = _getAccessToken();

    // Use the same headers but update the Authorization one
    final headers = Map<String, dynamic>.from(options.headers);
    if (newToken != null) {
      headers[ApiKeys.authorization] = '${ApiKeys.bearer} $newToken';
    }

    final newOptions = options.copyWith(headers: headers);

    // Use the injected dio instance to make the retry request
    return dio.fetch(newOptions);
  }
}
