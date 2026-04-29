// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiResponse<T>(
  data: fromJsonT(json['data']),
  status: $enumDecode(_$ResponseStatusEnumMap, json['status']),
  errorMsg: json['errorMsg'] as String?,
);

Map<String, dynamic> _$ApiResponseToJson<T>(
  ApiResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'data': toJsonT(instance.data),
  'status': _$ResponseStatusEnumMap[instance.status]!,
  'errorMsg': instance.errorMsg,
};

const _$ResponseStatusEnumMap = {ResponseStatus.T: 'T', ResponseStatus.F: 'F'};
