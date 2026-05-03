// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jwt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Jwt _$JwtFromJson(Map<String, dynamic> json) => Jwt(
  accessToken: json['token'] as String?,
  refreshToken: json['refresh_token'] as String?,
  tokenExpiresAt: json['token_expires_at'] as String?,
  refreshTokenExpiresAt: json['refresh_token_expires_at'] as String?,
);

Map<String, dynamic> _$JwtToJson(Jwt instance) => <String, dynamic>{
  'token': instance.accessToken,
  'refresh_token': instance.refreshToken,
  'token_expires_at': instance.tokenExpiresAt,
  'refresh_token_expires_at': instance.refreshTokenExpiresAt,
};
