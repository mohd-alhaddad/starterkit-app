import 'package:json_annotation/json_annotation.dart';
import 'package:starterkit/src/core/enums/enums.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  const ApiResponse({
    required this.data,
    required this.status,
    required this.errorMsg,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  final T data;
  final ResponseStatus status;
  final String? errorMsg;

  bool get isSuccess => status == ResponseStatus.T;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
