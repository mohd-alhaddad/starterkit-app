import 'package:freezed_annotation/freezed_annotation.dart';


part 'jwt.g.dart';

@JsonSerializable()
class Jwt  {
  Jwt({this.token, this.tokenexpire});

  factory Jwt.fromJson(Map<String, dynamic> json) =>
      _$JwtFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$JwtToJson(this);

  final String? token;
  final DateTime? tokenexpire;
}
