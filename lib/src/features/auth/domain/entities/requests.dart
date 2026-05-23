import 'package:json_annotation/json_annotation.dart';

part 'requests.g.dart';

@JsonSerializable(createFactory: false)
class LoginRequest {
  LoginRequest({
    required this.identifier,
    required this.password,
    this.remember = false,
  });

  /// Email OR phone — matches `AuthController::login()` on the API.
  final String identifier;
  final String password;
  final bool remember;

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
    this.remember = false,
  });

  final String name;
  final String email;
  final String? phone;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  final bool remember;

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

/// PUT /me — only generic profile fields. Add new fields here as your
/// UserResource grows.
@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateMeRequest {
  UpdateMeRequest({this.name, this.phone});

  final String? name;
  final String? phone;

  Map<String, dynamic> toJson() => _$UpdateMeRequestToJson(this);
}

/// POST /me/password — change own password while logged in.
@JsonSerializable(createFactory: false)
class ChangePasswordRequest {
  ChangePasswordRequest({
    required this.currentPassword,
    required this.password,
    required this.passwordConfirmation,
  });

  @JsonKey(name: 'current_password')
  final String currentPassword;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;

  Map<String, dynamic> toJson() => _$ChangePasswordRequestToJson(this);
}
