import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

/// Mirrors `App\Http\Resources\UserResource` on the API side. Add a new field
/// here whenever UserResource grows — the starterkit pairs 1:1.
@JsonSerializable()
class User {
  const User({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.avatarUrl,
    this.role,
    this.permissions = const [],
    this.emailVerified,
    this.emailVerifiedAt,
    this.disabled,
    this.disabledAt,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  final int id;
  final String name;
  final String? email;
  final String? phone;

  /// Absolute URL for the user's avatar image (null when they haven't
  /// uploaded one). Use with `CachedNetworkImage` / `Image.network`.
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  final String? role;

  /// Flat list of permission slugs (e.g. `item.read`, `item.create`) the
  /// user is allowed to perform. The server still enforces these — the
  /// list is only used to hide UI affordances client-side via `IfCan`.
  final List<String> permissions;

  @JsonKey(name: 'email_verified')
  final bool? emailVerified;
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;

  @JsonKey(name: 'disabled')
  final bool? disabled;
  @JsonKey(name: 'disabled_at')
  final String? disabledAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  /// True when [permission] is in the user's permission set.
  bool can(String permission) => permissions.contains(permission);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    String? role,
    List<String>? permissions,
    bool? emailVerified,
    String? emailVerifiedAt,
    bool? disabled,
    String? disabledAt,
    String? createdAt,
    String? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      permissions: permissions ?? this.permissions,
      emailVerified: emailVerified ?? this.emailVerified,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      disabled: disabled ?? this.disabled,
      disabledAt: disabledAt ?? this.disabledAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
