// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) =>
    DashboardStats(
      totalGiven: json['total_given'] as String,
      totalReceivedVerified: json['total_received_verified'] as String,
      pendingAcknowledgments: (json['pending_acknowledgments'] as num).toInt(),
      activeGivingCount: (json['active_giving_count'] as num).toInt(),
      activeReceivingCount: (json['active_receiving_count'] as num).toInt(),
    );

Map<String, dynamic> _$DashboardStatsToJson(DashboardStats instance) =>
    <String, dynamic>{
      'total_given': instance.totalGiven,
      'total_received_verified': instance.totalReceivedVerified,
      'pending_acknowledgments': instance.pendingAcknowledgments,
      'active_giving_count': instance.activeGivingCount,
      'active_receiving_count': instance.activeReceivingCount,
    };

DashboardRanking _$DashboardRankingFromJson(Map<String, dynamic> json) =>
    DashboardRanking(
      tier: json['tier'] as String,
      threshold: json['threshold'] as String,
      progressPercent: (json['progress_percent'] as num).toInt(),
      nextTier: json['next_tier'] as String?,
      nextThreshold: json['next_threshold'] as String?,
      amountToNext: json['amount_to_next'] as String?,
    );

Map<String, dynamic> _$DashboardRankingToJson(DashboardRanking instance) =>
    <String, dynamic>{
      'tier': instance.tier,
      'threshold': instance.threshold,
      'next_tier': instance.nextTier,
      'next_threshold': instance.nextThreshold,
      'amount_to_next': instance.amountToNext,
      'progress_percent': instance.progressPercent,
    };

DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) =>
    DashboardData(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      stats: DashboardStats.fromJson(json['stats'] as Map<String, dynamic>),
      ranking: DashboardRanking.fromJson(
        json['ranking'] as Map<String, dynamic>,
      ),
      myGiving: (json['my_giving'] as List<dynamic>)
          .map((e) => ContributionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      myReceiving: (json['my_receiving'] as List<dynamic>)
          .map((e) => ContributionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardDataToJson(DashboardData instance) =>
    <String, dynamic>{
      'user': instance.user,
      'stats': instance.stats,
      'ranking': instance.ranking,
      'my_giving': instance.myGiving,
      'my_receiving': instance.myReceiving,
    };
