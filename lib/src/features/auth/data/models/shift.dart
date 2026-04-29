import 'package:freezed_annotation/freezed_annotation.dart';

part 'shift.g.dart';

@JsonSerializable()
class Shift {
  Shift({
    this.id,
    this.shiftNameA,
    this.nameOfDate,
    this.check1In,
    this.check1Out,
    this.workTime1,
    this.check2In,
    this.check2Out,
    this.workTime2,
    this.flexible,
  });

  factory Shift.fromJson(Map<String, dynamic> json) => _$ShiftFromJson(json);
  final int? id;
  final String? shiftNameA;
  final String? nameOfDate;
  final String? check1In;
  final String? check1Out;
  final int? workTime1;
  final String? check2In;
  final String? check2Out;
  final int? workTime2;
  final int? flexible;

  Map<String, dynamic> toJson() => _$ShiftToJson(this);
}
