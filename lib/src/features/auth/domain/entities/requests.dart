import 'package:freezed_annotation/freezed_annotation.dart';

part 'requests.g.dart';

@JsonSerializable()
class LoginRequest {
  LoginRequest({
    required this.employeecode,
    required this.activateCode,
    this.mobileSerailNo,
  });

  final String employeecode;
  final String activateCode;
  String? mobileSerailNo;

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class RefreshTokenRequest {
  RefreshTokenRequest({required this.employeecode, required this.activateCode});

  final String employeecode;
  final String activateCode;

  Map<String, dynamic> toJson() => _$RefreshTokenRequestToJson(this);
}
