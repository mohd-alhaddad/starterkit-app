// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationResource _$NotificationResourceFromJson(
  Map<String, dynamic> json,
) => NotificationResource(
  id: (json['id'] as String?) ?? '',
  type: (json['type'] as String?) ?? '',
  payload: (json['data'] as Map<String, dynamic>?) ?? const {},
  createdAt: (json['created_at'] as String?) ?? '',
  readAt: json['read_at'] as String?,
);

Map<String, dynamic> _$NotificationResourceToJson(
  NotificationResource instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'data': instance.payload,
  'read_at': instance.readAt,
  'created_at': instance.createdAt,
};
