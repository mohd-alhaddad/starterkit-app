import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';

typedef Lazy<T> = T Function();

sealed class Either<L, R> {
  const Either();

  bool get isLeft => this is Left<L, R>;

  bool get isRight => this is Right<L, R>;

  L get left => fold<L>(
    (value) => value,
    (right) =>
        throw Exception('Illegal use. You should check isLeft before calling'),
  );

  R get right => fold<R>(
    (left) =>
        throw Exception('Illegal use. You should check isRight before calling'),
    (value) => value,
  );

  T fold<T>(T Function(L left) fnL, T Function(R right) fnR);

  static Future<Either<L, R>> tryEither<L extends Object, R>(
    L Function(L l) onLeft,
    Future<dynamic> Function() onRight,
  ) async {
    try {
      final result = await onRight();
      return Right(result as R);
    } catch (e) {
      return Left(onLeft(e as L));
    }
  }

  static Future<Either<Failure, R>> tryFailure<R>(
    Future<R> Function() onRight,
  ) async {
    try {
      final result = await onRight();
      return Right(result);
    } catch (exception) {
      return Left(_handleException(exception));
    }
  }

  /// Handles different types of exceptions and converts them to Failure
  static Failure _handleException(Object exception) {
    if (exception is DioException) {
      return _handleDioException(exception);
    }

    // Handle SSE Failures (thrown directly by executeAndWait)
    if (exception is Failure) {
      return exception;
    }

    // Handle unexpected exceptions with a generic error message
    return Failure(
      ResponseStatus.F,
      LocaleKeys.default_error.tr(),
    );
  }

  /// Handles DioException and extracts appropriate error message
  static Failure _handleDioException(DioException exception) {
    // Check for network connectivity issues first
    if (_isNetworkError(exception.type)) {
      return Failure(
        ResponseStatus.F,
        LocaleKeys.no_internet_connection.tr(),
      );
    }

    final statusCode = exception.response?.statusCode;

    // Extract error message from response or exception
    final errorMessage = _extractErrorMessage(exception, statusCode);

    // Extract field-level validation errors if present
    final fieldErrors = _extractFieldErrors(exception.response?.data);

    // Build a multi-line message that includes the field errors so it shows
    // up everywhere `failure.errorMsg` is rendered.
    final composedMessage = (fieldErrors != null && fieldErrors.isNotEmpty)
        ? _composeMessage(errorMessage, fieldErrors)
        : errorMessage;

    // 429 — pick up Retry-After so the form can disable submit + show
    // a countdown until the rate-limit window resets.
    final retryAfter = statusCode == 429
        ? _extractRetryAfter(exception.response?.headers.map)
        : null;

    return Failure(
      ResponseStatus.F,
      composedMessage,
      statusCode: statusCode,
      errors: fieldErrors,
      retryAfterSeconds: retryAfter,
    );
  }

  /// Reads `Retry-After` header. Per RFC 7231 it can be either a
  /// non-negative integer (seconds) or an HTTP-date. We handle the integer
  /// form — the HTTP-date form is rare in API responses and not worth the
  /// parse complexity here.
  static int? _extractRetryAfter(Map<String, List<String>>? headers) {
    if (headers == null) return null;
    // Header lookups are case-insensitive; Dio normalizes to lowercase keys.
    final raw = headers['retry-after']?.firstOrNull ??
        headers['Retry-After']?.firstOrNull;
    if (raw == null) return null;
    final asInt = int.tryParse(raw.trim());
    if (asInt != null && asInt > 0) return asInt;
    return null;
  }

  /// Reads `errors: { field: [msg, ...] }` from the API response.
  static Map<String, List<String>>? _extractFieldErrors(dynamic data) {
    Map<String, dynamic>? map;
    if (data is Map<String, dynamic>) {
      map = data;
    } else if (data is String) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) map = decoded;
      } catch (_) {/* not JSON */}
    }
    if (map == null) return null;
    final raw = map['errors'];
    if (raw is! Map) return null;
    final out = <String, List<String>>{};
    raw.forEach((key, value) {
      if (value is List) {
        out[key.toString()] =
            value.map((e) => e?.toString() ?? '').where((s) => s.isNotEmpty).toList();
      } else if (value is String && value.isNotEmpty) {
        out[key.toString()] = [value];
      }
    });
    return out.isEmpty ? null : out;
  }

  static String _composeMessage(
    String topMessage,
    Map<String, List<String>> errors,
  ) {
    final lines = <String>[topMessage];
    for (final list in errors.values) {
      for (final m in list) {
        if (m.isNotEmpty) lines.add('• $m');
      }
    }
    return lines.join('\n');
  }

  /// Determines if the exception is related to network connectivity
  static bool _isNetworkError(DioExceptionType type) {
    return type == DioExceptionType.connectionTimeout ||
        type == DioExceptionType.receiveTimeout ||
        type == DioExceptionType.sendTimeout ||
        type == DioExceptionType.connectionError;
  }

  /// Extracts error message with priority: Server message > Dio message > Status-based > Default
  static String _extractErrorMessage(DioException exception, int? statusCode) {
    final responseData = exception.response?.data;

    // Try to parse server error message
    final serverMessage = _parseServerErrorMessage(responseData);
    if (serverMessage != null) {
      return serverMessage;
    }

    // Fall back to Dio's error message (may be updated by interceptor)
    if (exception.message != null && exception.message!.isNotEmpty) {
      return exception.message!;
    }

    // Use status code-specific message if available
    if (statusCode != null) {
      final statusMessage = _getErrorMessageForStatusCode(statusCode);
      if (statusMessage != null) {
        return statusMessage;
      }
    }

    // Last resort: generic error
    return LocaleKeys.default_error.tr();
  }

  /// Parses server response data to extract error message
  static String? _parseServerErrorMessage(dynamic responseData) {
    if (responseData == null) {
      return null;
    }

    // Handle string responses (may be JSON)
    if (responseData is String) {
      return _parseStringResponse(responseData);
    }

    // Handle map responses
    if (responseData is Map<String, dynamic>) {
      final message = responseData['message']?.toString();
      if (message != null && message.isNotEmpty) return message;
      return responseData['errorMsg']?.toString();
    }

    // Handle other types by converting to string
    return responseData.toString();
  }

  /// Parses string response data, handling JSON when possible
  static String? _parseStringResponse(String responseData) {
    try {
      final decoded = jsonDecode(responseData);
      if (decoded is Map<String, dynamic>) {
        final msg = decoded['message']?.toString();
        if (msg != null && msg.isNotEmpty) return msg;
        return decoded['errorMsg']?.toString();
      }
      return null;
    } catch (_) {
      // If not valid JSON, treat the string itself as the error message
      return responseData;
    }
  }

  /// Returns specific error message based on HTTP status code
  static String? _getErrorMessageForStatusCode(int statusCode) {
    switch (statusCode) {
      // Client errors (4xx)
      case 400:
        return LocaleKeys.bad_request_error.tr();
      case 401:
        return LocaleKeys.unauthorized_error.tr();
      case 403:
        return LocaleKeys.forbidden_error.tr();
      case 404:
        return LocaleKeys.not_found_error.tr();
      case 408:
        return LocaleKeys.request_timeout_error.tr();
      case 409:
        return LocaleKeys.conflict_error.tr();
      case 422:
        return LocaleKeys.validation_error.tr();
      case 429:
        return LocaleKeys.too_many_requests_error.tr();
      
      // Server errors (5xx)
      case 500:
        return LocaleKeys.internal_server_error.tr();
      case 502:
        return LocaleKeys.bad_gateway_error.tr();
      case 503:
        return LocaleKeys.service_unavailable_error.tr();
      case 504:
        return LocaleKeys.gateway_timeout_error.tr();
      
      // Generic categories
      case >= 400 && < 500:
        return LocaleKeys.client_error.tr();
      case >= 500 && < 600:
        return LocaleKeys.server_error.tr();
      
      default:
        return null;
    }
  }

  @override
  bool operator ==(Object obj) {
    return fold(
      (left) => obj is Left && left == obj.value,
      (right) => obj is Right && right == obj.value,
    );
  }

  @override
  int get hashCode => fold((left) => left.hashCode, (right) => right.hashCode);
}

/// Used for "failure"
class Left<L, R> extends Either<L, R> {
  const Left(this.value);

  final L value;

  @override
  T fold<T>(T Function(L left) fnL, T Function(R right) fnR) {
    return fnL(value);
  }
}

/// Used for "success"
class Right<L, R> extends Either<L, R> {
  const Right(this.value);

  final R value;

  @override
  T fold<T>(T Function(L left) fnL, T Function(R right) fnR) {
    return fnR(value);
  }
}
