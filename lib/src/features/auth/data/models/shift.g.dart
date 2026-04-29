// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Shift _$ShiftFromJson(Map<String, dynamic> json) => Shift(
  id: (json['id'] as num?)?.toInt(),
  shiftNameA: json['shiftNameA'] as String?,
  nameOfDate: json['nameOfDate'] as String?,
  check1In: json['check1In'] as String?,
  check1Out: json['check1Out'] as String?,
  workTime1: (json['workTime1'] as num?)?.toInt(),
  check2In: json['check2In'] as String?,
  check2Out: json['check2Out'] as String?,
  workTime2: (json['workTime2'] as num?)?.toInt(),
  flexible: (json['flexible'] as num?)?.toInt(),
);

Map<String, dynamic> _$ShiftToJson(Shift instance) => <String, dynamic>{
  'id': instance.id,
  'shiftNameA': instance.shiftNameA,
  'nameOfDate': instance.nameOfDate,
  'check1In': instance.check1In,
  'check1Out': instance.check1Out,
  'workTime1': instance.workTime1,
  'check2In': instance.check2In,
  'check2Out': instance.check2Out,
  'workTime2': instance.workTime2,
  'flexible': instance.flexible,
};
