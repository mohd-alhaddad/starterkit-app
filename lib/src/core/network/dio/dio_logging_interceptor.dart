import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:starterkit_mobile/src/core/utils/app_logger.dart';

/// Dio interceptor that logs request/response/error events but redacts
/// anything sensitive — Authorization header, refresh tokens in the body,
/// password fields. Replaces `LogInterceptor()` which dumps every header
/// verbatim and would leak the bearer to whichever sink reads logs.
///
/// In release mode it's a no-op by default; flip [enableInRelease] to log
/// warnings + errors on staging.
class DioLoggingInterceptor extends Interceptor {
  DioLoggingInterceptor({this.enableInRelease = false});

  final bool enableInRelease;

  static const _sensitiveHeaders = {
    'authorization',
    'cookie',
    'set-cookie',
    'x-api-key',
    'proxy-authorization',
  };

  static const _sensitiveBodyKeys = {
    'password',
    'password_confirmation',
    'current_password',
    'refresh_token',
    'token',
  };

  bool get _active => kDebugMode || enableInRelease;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    if (_active) {
      AppLogger.d(
        'dio',
        '→ ${options.method} ${options.uri}\n'
        '  headers: ${_redactHeaders(options.headers)}\n'
        '  body: ${_redactBody(options.data)}',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    if (_active) {
      AppLogger.d(
        'dio',
        '← ${response.statusCode} ${response.requestOptions.method} '
        '${response.requestOptions.uri}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_active) {
      AppLogger.w(
        'dio',
        '✗ ${err.response?.statusCode ?? '—'} '
        '${err.requestOptions.method} ${err.requestOptions.uri}\n'
        '  type: ${err.type}\n'
        '  message: ${err.message}',
      );
    }
    handler.next(err);
  }

  Map<String, dynamic> _redactHeaders(Map<String, dynamic> headers) {
    return headers.map((k, v) {
      if (_sensitiveHeaders.contains(k.toLowerCase())) {
        return MapEntry(k, '••• redacted •••');
      }
      return MapEntry(k, v);
    });
  }

  Object? _redactBody(Object? data) {
    if (data is Map<String, dynamic>) {
      return data.map((k, v) {
        if (_sensitiveBodyKeys.contains(k.toLowerCase())) {
          return MapEntry(k, '••• redacted •••');
        }
        return MapEntry(k, v);
      });
    }
    return data;
  }
}
