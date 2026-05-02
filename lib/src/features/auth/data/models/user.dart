import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  User({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.rankingTier,
    this.totalVerifiedContribution,
    this.nextTier,
    this.nextTierThreshold,
    this.amountToNextTier,
    this.hideRanking,
    this.hidePaymentsOnOpen,
    this.notifyInApp,
    this.notifyExternal,
    this.emailVerified,
    this.emailVerifiedAt,
    this.lastActiveAt,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  final int id;
  final String name;
  final String? email;
  final String? phone;
  @JsonKey(name: 'ranking_tier')
  final String? rankingTier;
  @JsonKey(name: 'total_verified_contribution')
  final String? totalVerifiedContribution;
  @JsonKey(name: 'next_tier')
  final String? nextTier;
  @JsonKey(name: 'next_tier_threshold')
  final String? nextTierThreshold;
  @JsonKey(name: 'amount_to_next_tier')
  final String? amountToNextTier;
  @JsonKey(name: 'hide_ranking')
  final bool? hideRanking;
  @JsonKey(name: 'hide_payments_on_open')
  final bool? hidePaymentsOnOpen;
  @JsonKey(name: 'notify_in_app')
  final bool? notifyInApp;
  @JsonKey(name: 'notify_external')
  final bool? notifyExternal;
  @JsonKey(name: 'email_verified')
  final bool? emailVerified;
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  @JsonKey(name: 'last_active_at')
  final String? lastActiveAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? rankingTier,
    String? totalVerifiedContribution,
    String? nextTier,
    String? nextTierThreshold,
    String? amountToNextTier,
    bool? hideRanking,
    bool? hidePaymentsOnOpen,
    bool? notifyInApp,
    bool? notifyExternal,
    bool? emailVerified,
    String? emailVerifiedAt,
    String? lastActiveAt,
    String? createdAt,
    String? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      rankingTier: rankingTier ?? this.rankingTier,
      totalVerifiedContribution:
          totalVerifiedContribution ?? this.totalVerifiedContribution,
      nextTier: nextTier ?? this.nextTier,
      nextTierThreshold: nextTierThreshold ?? this.nextTierThreshold,
      amountToNextTier: amountToNextTier ?? this.amountToNextTier,
      hideRanking: hideRanking ?? this.hideRanking,
      hidePaymentsOnOpen: hidePaymentsOnOpen ?? this.hidePaymentsOnOpen,
      notifyInApp: notifyInApp ?? this.notifyInApp,
      notifyExternal: notifyExternal ?? this.notifyExternal,
      emailVerified: emailVerified ?? this.emailVerified,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@JsonSerializable()
class UserMini {
  const UserMini({required this.id, required this.name, this.rankingTier});

  factory UserMini.fromJson(Map<String, dynamic> json) =>
      _$UserMiniFromJson(json);

  final int id;
  final String name;
  @JsonKey(name: 'ranking_tier')
  final String? rankingTier;

  Map<String, dynamic> toJson() => _$UserMiniToJson(this);
}
