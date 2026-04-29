// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jwt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Jwt _$JwtFromJson(Map<String, dynamic> json) => Jwt(
  token: json['token'] as String?,
  tokenexpire: json['tokenexpire'] == null
      ? null
      : DateTime.parse(json['tokenexpire'] as String),
);

Map<String, dynamic> _$JwtToJson(Jwt instance) => <String, dynamic>{
  'token': instance.token,
  'tokenexpire': instance.tokenexpire?.toIso8601String(),
};
