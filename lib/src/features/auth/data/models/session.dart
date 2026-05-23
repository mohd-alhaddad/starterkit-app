import 'package:json_annotation/json_annotation.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/jwt.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/user.dart';

part 'session.g.dart';

@JsonSerializable(explicitToJson: true)
class Session {
  const Session({required this.jwt, required this.user});

  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);

  factory Session.fromAuthResponse(Map<String, dynamic> json) {
    final userJson = json['user'] as Map<String, dynamic>?;
    final tokensJson = json['tokens'] as Map<String, dynamic>? ?? json;
    return Session(
      jwt: Jwt.fromJson(tokensJson),
      user: User.fromJson(userJson ?? const {}),
    );
  }

  final Jwt jwt;
  final User user;

  Map<String, dynamic> toJson() => _$SessionToJson(this);

  Session copyWith({Jwt? jwt, User? user}) =>
      Session(jwt: jwt ?? this.jwt, user: user ?? this.user);
}
