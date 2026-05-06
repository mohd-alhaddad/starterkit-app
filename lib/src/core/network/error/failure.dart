import 'package:starterkit/src/core/enums/enums.dart';

class Failure implements Exception {
  Failure(this.status, this.errorMsg, {this.statusCode, this.errors});

  factory Failure.error(String message, {int? statusCode}) =>
      Failure(ResponseStatus.F, message, statusCode: statusCode);

  final ResponseStatus status;
  String errorMsg;
  final int? statusCode;

  /// Field-level validation errors, e.g. {"email": ["..."], "phone": ["..."]}
  final Map<String, List<String>>? errors;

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
