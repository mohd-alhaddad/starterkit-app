// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
  employeecode: json['employeecode'] as String,
  activateCode: json['activateCode'] as String,
  mobileSerailNo: json['mobileSerailNo'] as String?,
);

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'employeecode': instance.employeecode,
      'activateCode': instance.activateCode,
      'mobileSerailNo': instance.mobileSerailNo,
    };

RefreshTokenRequest _$RefreshTokenRequestFromJson(Map<String, dynamic> json) =>
    RefreshTokenRequest(
      employeecode: json['employeecode'] as String,
      activateCode: json['activateCode'] as String,
    );

Map<String, dynamic> _$RefreshTokenRequestToJson(
  RefreshTokenRequest instance,
) => <String, dynamic>{
  'employeecode': instance.employeecode,
  'activateCode': instance.activateCode,
};
