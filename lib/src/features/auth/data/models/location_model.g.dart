// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      id: (json['id'] as num?)?.toInt(),
      companyCode: (json['companyCode'] as num?)?.toInt(),
      locationNameA: json['locationNameA'] as String?,
      locationNameE: json['locationNameE'] as String?,
      locationStatus: json['locationStatus'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      allowedSpace: (json['allowedSpace'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'companyCode': instance.companyCode,
      'locationNameA': instance.locationNameA,
      'locationNameE': instance.locationNameE,
      'locationStatus': instance.locationStatus,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'allowedSpace': instance.allowedSpace,
    };
