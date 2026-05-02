// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  rankingTier: json['ranking_tier'] as String?,
  totalVerifiedContribution: json['total_verified_contribution'] as String?,
  nextTier: json['next_tier'] as String?,
  nextTierThreshold: json['next_tier_threshold'] as String?,
  amountToNextTier: json['amount_to_next_tier'] as String?,
  hideRanking: json['hide_ranking'] as bool?,
  hidePaymentsOnOpen: json['hide_payments_on_open'] as bool?,
  notifyInApp: json['notify_in_app'] as bool?,
  notifyExternal: json['notify_external'] as bool?,
  emailVerified: json['email_verified'] as bool?,
  emailVerifiedAt: json['email_verified_at'] as String?,
  lastActiveAt: json['last_active_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'ranking_tier': instance.rankingTier,
  'total_verified_contribution': instance.totalVerifiedContribution,
  'next_tier': instance.nextTier,
  'next_tier_threshold': instance.nextTierThreshold,
  'amount_to_next_tier': instance.amountToNextTier,
  'hide_ranking': instance.hideRanking,
  'hide_payments_on_open': instance.hidePaymentsOnOpen,
  'notify_in_app': instance.notifyInApp,
  'notify_external': instance.notifyExternal,
  'email_verified': instance.emailVerified,
  'email_verified_at': instance.emailVerifiedAt,
  'last_active_at': instance.lastActiveAt,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

UserMini _$UserMiniFromJson(Map<String, dynamic> json) => UserMini(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  rankingTier: json['ranking_tier'] as String?,
);

Map<String, dynamic> _$UserMiniToJson(UserMini instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'ranking_tier': instance.rankingTier,
};
