// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ItemUpsertRequestToJson(ItemUpsertRequest instance) {
  final val = <String, dynamic>{};
  void writeNotNull(String key, dynamic value) {
    if (value != null) val[key] = value;
  }
  val['name'] = instance.name;
  writeNotNull('description', instance.description);
  writeNotNull('is_active', instance.isActive);
  return val;
}
