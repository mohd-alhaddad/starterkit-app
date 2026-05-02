import 'package:json_annotation/json_annotation.dart';

part 'requests.g.dart';

@JsonSerializable(createFactory: false)
class LoginRequest {
  LoginRequest({required this.identifier, required this.password});

  final String identifier;
  final String password;

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class RegisterRequest {
  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    this.phone,
  });

  final String name;
  final String email;
  final String? phone;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class RefreshTokenRequest {
  RefreshTokenRequest({required this.refreshToken});

  @JsonKey(name: 'refresh_token')
  final String refreshToken;

  Map<String, dynamic> toJson() => _$RefreshTokenRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class ForgotPasswordRequest {
  ForgotPasswordRequest({required this.email});

  final String email;

  Map<String, dynamic> toJson() => _$ForgotPasswordRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class ResetPasswordRequest {
  ResetPasswordRequest({
    required this.email,
    required this.token,
    required this.password,
    required this.passwordConfirmation,
  });

  final String email;
  final String token;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;

  Map<String, dynamic> toJson() => _$ResetPasswordRequestToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateMeRequest {
  UpdateMeRequest({
    this.name,
    this.phone,
    this.hideRanking,
    this.hidePaymentsOnOpen,
    this.notifyInApp,
    this.notifyExternal,
  });

  final String? name;
  final String? phone;
  @JsonKey(name: 'hide_ranking')
  final bool? hideRanking;
  @JsonKey(name: 'hide_payments_on_open')
  final bool? hidePaymentsOnOpen;
  @JsonKey(name: 'notify_in_app')
  final bool? notifyInApp;
  @JsonKey(name: 'notify_external')
  final bool? notifyExternal;

  Map<String, dynamic> toJson() => _$UpdateMeRequestToJson(this);
}
