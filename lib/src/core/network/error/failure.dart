import 'package:starterkit/src/core/enums/enums.dart';

class Failure implements Exception {
  Failure(this.status, this.errorMsg, {this.statusCode});

  final ResponseStatus status;
  String errorMsg;
  final int? statusCode;
}
