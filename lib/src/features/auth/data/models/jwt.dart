import 'package:json_annotation/json_annotation.dart';

part 'jwt.g.dart';

@JsonSerializable()
class Jwt {
  const Jwt({
    this.accessToken,
    this.refreshToken,
    this.tokenExpiresAt,
    this.refreshTokenExpiresAt,
  });

  factory Jwt.fromJson(Map<String, dynamic> json) => _$JwtFromJson(json);

  @JsonKey(name: 'token')
  final String? accessToken;
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;
  @JsonKey(name: 'token_expires_at')
  final String? tokenExpiresAt;
  @JsonKey(name: 'refresh_token_expires_at')
  final String? refreshTokenExpiresAt;

  String? get token => accessToken;

  Map<String, dynamic> toJson() => _$JwtToJson(this);

  Jwt copyWith({
    String? accessToken,
    String? refreshToken,
    String? tokenExpiresAt,
    String? refreshTokenExpiresAt,
  }) {
    return Jwt(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      tokenExpiresAt: tokenExpiresAt ?? this.tokenExpiresAt,
      refreshTokenExpiresAt:
          refreshTokenExpiresAt ?? this.refreshTokenExpiresAt,
    );
  }
}
