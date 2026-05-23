// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      emailVerified: json['email_verified'] as bool?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      disabled: json['disabled'] as bool?,
      disabledAt: json['disabled_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'avatar_url': instance.avatarUrl,
      'role': instance.role,
      'permissions': instance.permissions,
      'email_verified': instance.emailVerified,
      'email_verified_at': instance.emailVerifiedAt,
      'disabled': instance.disabled,
      'disabled_at': instance.disabledAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
