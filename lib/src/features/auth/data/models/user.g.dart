// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num?)?.toInt(),
  companyCode: (json['companyCode'] as num?)?.toInt(),
  employeeCode: json['employeeCode'] as String?,
  employeeNameA: json['employeeNameA'] as String?,
  employeeNameE: json['employeeNameE'] as String?,
  idnumber: json['idnumber'] as String?,
  locationCode: (json['locationCode'] as num?)?.toInt(),
  jobCode: json['jobCode'] as String?,
  empStatus: json['empStatus'] as String?,
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
  gender: json['gender'] as String?,
  maritalStatus: json['maritalStatus'] as String?,
  basicSalary: (json['basicSalary'] as num?)?.toDouble(),
  housingAllowance: (json['housingAllowance'] as num?)?.toDouble(),
  otherAllowances: (json['otherAllowances'] as num?)?.toDouble(),
  idnumberExpiryDate: json['idnumberExpiryDate'] == null
      ? null
      : DateTime.parse(json['idnumberExpiryDate'] as String),
  passportNo: json['passportNo'] as String?,
  passportExpiryDate: json['passportExpiryDate'] == null
      ? null
      : DateTime.parse(json['passportExpiryDate'] as String),
  startingDate: json['startingDate'] == null
      ? null
      : DateTime.parse(json['startingDate'] as String),
  address: json['address'] as String?,
  phone1: json['phone1'] as String?,
  phone2: json['phone2'] as String?,
  eMail: json['eMail'] as String?,
  shiftId: (json['shiftId'] as num?)?.toInt(),
  startFinger: json['startFinger'] == null
      ? null
      : DateTime.parse(json['startFinger'] as String),
  fingerNotNeed1: json['fingerNotNeed1'] as bool?,
  fingerNotNeed2: json['fingerNotNeed2'] as bool?,
  activateCode: json['activateCode'] as String?,
  mobileSerailNo: json['mobileSerailNo'] as String?,
  bankAccountNo: json['bankAccountNo'] as String?,
  ibanCode: json['ibanCode'] as String?,
  advanceBalance: (json['advanceBalance'] as num?)?.toDouble(),
  discountMethod: json['discountMethod'] as String?,
  monthlyAdvanceDiscount: (json['monthlyAdvanceDiscount'] as num?)?.toDouble(),
  discountSocialInsurance: json['discountSocialInsurance'] as bool?,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'companyCode': instance.companyCode,
  'employeeCode': instance.employeeCode,
  'employeeNameA': instance.employeeNameA,
  'employeeNameE': instance.employeeNameE,
  'idnumber': instance.idnumber,
  'locationCode': instance.locationCode,
  'jobCode': instance.jobCode,
  'empStatus': instance.empStatus,
  'birthDate': instance.birthDate?.toIso8601String(),
  'gender': instance.gender,
  'maritalStatus': instance.maritalStatus,
  'basicSalary': instance.basicSalary,
  'housingAllowance': instance.housingAllowance,
  'otherAllowances': instance.otherAllowances,
  'idnumberExpiryDate': instance.idnumberExpiryDate?.toIso8601String(),
  'passportNo': instance.passportNo,
  'passportExpiryDate': instance.passportExpiryDate?.toIso8601String(),
  'startingDate': instance.startingDate?.toIso8601String(),
  'address': instance.address,
  'phone1': instance.phone1,
  'phone2': instance.phone2,
  'eMail': instance.eMail,
  'shiftId': instance.shiftId,
  'startFinger': instance.startFinger?.toIso8601String(),
  'fingerNotNeed1': instance.fingerNotNeed1,
  'fingerNotNeed2': instance.fingerNotNeed2,
  'activateCode': instance.activateCode,
  'mobileSerailNo': instance.mobileSerailNo,
  'bankAccountNo': instance.bankAccountNo,
  'ibanCode': instance.ibanCode,
  'advanceBalance': instance.advanceBalance,
  'discountMethod': instance.discountMethod,
  'monthlyAdvanceDiscount': instance.monthlyAdvanceDiscount,
  'discountSocialInsurance': instance.discountSocialInsurance,
};
