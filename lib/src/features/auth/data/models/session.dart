import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starterkit/src/features/auth/data/models/jwt.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';

part 'session.freezed.dart';
part 'session.g.dart';

@freezed
@JsonSerializable()
class Session with _$Session {
  Session({required this.jwt, required this.employee});

  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SessionToJson(this);

  @override
  final Jwt jwt;
  @override
  final User employee;
}
