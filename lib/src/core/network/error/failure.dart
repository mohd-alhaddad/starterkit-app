import 'package:starterkit_mobile/src/core/enums/enums.dart';

class Failure implements Exception {
  Failure(
    this.status,
    this.errorMsg, {
    this.statusCode,
    this.errors,
    this.retryAfterSeconds,
  });

  factory Failure.error(String message, {int? statusCode}) =>
      Failure(ResponseStatus.F, message, statusCode: statusCode);

  final ResponseStatus status;
  String errorMsg;
  final int? statusCode;

  /// Field-level validation errors, e.g. {"email": ["..."], "phone": ["..."]}
  final Map<String, List<String>>? errors;

  /// Seconds until the rate-limit window resets — populated from the
  /// `Retry-After` header on 429 responses. Forms read this to disable
  /// their submit button and render a live countdown.
  final int? retryAfterSeconds;

  /// True when this failure carries a 429 + a usable Retry-After value.
  bool get isRateLimited =>
      statusCode == 429 &&
      retryAfterSeconds != null &&
      retryAfterSeconds! > 0;

  /// Multi-line message combining top-level message and all field errors.
  String get detailedMessage {
    if (errors == null || errors!.isEmpty) return errorMsg;
    final lines = <String>[errorMsg];
    for (final list in errors!.values) {
      for (final m in list) {
        lines.add('• $m');
      }
    }
    return lines.join('\n');
  }
}
