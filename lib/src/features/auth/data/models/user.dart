import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {

  User({
    this.id,
    this.companyCode,
    this.employeeCode,
    this.employeeNameA,
    this.employeeNameE,
    this.idnumber,
    this.locationCode,
    this.jobCode,
    this.empStatus,
    this.birthDate,
    this.gender,
    this.maritalStatus,
    this.basicSalary,
    this.housingAllowance,
    this.otherAllowances,
    this.idnumberExpiryDate,
    this.passportNo,
    this.passportExpiryDate,
    this.startingDate,
    this.address,
    this.phone1,
    this.phone2,
    this.eMail,
    this.shiftId,
    this.startFinger,
    this.fingerNotNeed1,
    this.fingerNotNeed2,
    this.activateCode,
    this.mobileSerailNo,
    this.bankAccountNo,
    this.ibanCode,
    this.advanceBalance,
    this.discountMethod,
    this.monthlyAdvanceDiscount,
    this.discountSocialInsurance,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  final int? id;
  final int? companyCode;
  final String? employeeCode;
  final String? employeeNameA;
  final String? employeeNameE;
  final String? idnumber;
  final int? locationCode;
  final String? jobCode;
  final String? empStatus;
  final DateTime? birthDate;
  final String? gender;
  final String? maritalStatus;
  final double? basicSalary;
  final double? housingAllowance;
  final double? otherAllowances;
  final DateTime? idnumberExpiryDate;
  final String? passportNo;
  final DateTime? passportExpiryDate;
  final DateTime? startingDate;
  final String? address;
  final String? phone1;
  final String? phone2;
  final String? eMail;
  final int? shiftId;
  final DateTime? startFinger;
  final bool? fingerNotNeed1;
  final bool? fingerNotNeed2;
  final String? activateCode;
  final String? mobileSerailNo;
  final String? bankAccountNo;
  final String? ibanCode;
  final double? advanceBalance;
  final String? discountMethod;
  final double? monthlyAdvanceDiscount;
  final bool? discountSocialInsurance;

  @override
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
