// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Session _$SessionFromJson(Map<String, dynamic> json) => Session(
  jwt: Jwt.fromJson(json['jwt'] as Map<String, dynamic>),
  employee: User.fromJson(json['employee'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SessionToJson(Session instance) => <String, dynamic>{
  'jwt': instance.jwt,
  'employee': instance.employee,
};
