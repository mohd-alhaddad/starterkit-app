import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:starterkit_mobile/env/env.dart';
import 'package:starterkit_mobile/src/core/network/dio/api_keys.dart';
import 'package:starterkit_mobile/src/features/auth/data/sources/auth_api.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';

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
    if (!options.headers.containsKey(ApiKeys.authorization)) {
      final token = _getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers[ApiKeys.authorization] = '${ApiKeys.bearer} $token';
      }
    }
    options.headers[ApiKeys.acceptLanguage] = _currentLanguage();
    return handler.next(options);
  }

  String _currentLanguage() {
    try {
      return Intl.getCurrentLocale().split('_').first;
    } catch (_) {
      return 'ar';
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    if (err.requestOptions.path.contains('refresh') ||
        err.requestOptions.path.contains('login')) {
      return handler.next(err);
    }

    final refreshTokenValue = _getRefreshToken();
    if (refreshTokenValue == null || refreshTokenValue.isEmpty) {
      return handler.next(err);
    }

    if (_refreshCompleter != null) {
      final success = await _refreshCompleter!.future;
      if (success) {
        try {
          final response = await _retryRequest(err.requestOptions);
          return handler.resolve(response);
        } catch (_) {
          return handler.next(err);
        }
      } else {
        return handler.next(err);
      }
    }

    _refreshCompleter = Completer<bool>();
    final success = await _refreshToken(refreshTokenValue);
    _refreshCompleter!.complete(success);
    _refreshCompleter = null;

    if (success) {
      try {
        final response = await _retryRequest(err.requestOptions);
        return handler.resolve(response);
      } catch (_) {
        return handler.next(err);
      }
    } else {
      return handler.next(err);
    }
  }

  String? _getAccessToken() {
    try {
      return ref.read(sessionStateProvider)?.jwt.accessToken;
    } catch (_) {
      return null;
    }
  }

  String? _getRefreshToken() {
    try {
      return ref.read(sessionStateProvider)?.jwt.refreshToken;
    } catch (_) {
      return null;
    }
  }

  Future<bool> _refreshToken(String refreshToken) async {
    try {
      final refreshDio = Dio()
        ..options.baseUrl = Env.BASE_URL
        ..options.headers = {ApiKeys.accept: ApiKeys.applicationJson};
      final authApi = AuthApi(refreshDio);
      final sessionNotifier = ref.read(sessionStateProvider.notifier);
      final response = await authApi.refreshToken(
        RefreshTokenRequest(refreshToken: refreshToken),
      );
      if (!response.success || response.data == null) return false;
      await sessionNotifier.updateTokenFromMap(response.data! as Map<String, dynamic>);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions options) async {
    final newToken = _getAccessToken();
    final headers = Map<String, dynamic>.from(options.headers);
    if (newToken != null) {
      headers[ApiKeys.authorization] = '${ApiKeys.bearer} $newToken';
    }
    final newOptions = options.copyWith(headers: headers);
    return dio.fetch(newOptions);
  }
}
