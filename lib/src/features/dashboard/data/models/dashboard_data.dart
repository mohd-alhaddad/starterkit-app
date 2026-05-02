import 'package:json_annotation/json_annotation.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_summary.dart';

part 'dashboard_data.g.dart';

@JsonSerializable()
class DashboardStats {
  const DashboardStats({
    required this.totalGiven,
    required this.totalReceivedVerified,
    required this.pendingAcknowledgments,
    required this.activeGivingCount,
    required this.activeReceivingCount,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);

  @JsonKey(name: 'total_given')
  final String totalGiven;
  @JsonKey(name: 'total_received_verified')
  final String totalReceivedVerified;
  @JsonKey(name: 'pending_acknowledgments')
  final int pendingAcknowledgments;
  @JsonKey(name: 'active_giving_count')
  final int activeGivingCount;
  @JsonKey(name: 'active_receiving_count')
  final int activeReceivingCount;

  Map<String, dynamic> toJson() => _$DashboardStatsToJson(this);
}

@JsonSerializable()
class DashboardRanking {
  const DashboardRanking({
    required this.tier,
    required this.threshold,
    required this.progressPercent,
    this.nextTier,
    this.nextThreshold,
    this.amountToNext,
  });

  factory DashboardRanking.fromJson(Map<String, dynamic> json) =>
      _$DashboardRankingFromJson(json);

  final String tier;
  final String threshold;
  @JsonKey(name: 'next_tier')
  final String? nextTier;
  @JsonKey(name: 'next_threshold')
  final String? nextThreshold;
  @JsonKey(name: 'amount_to_next')
  final String? amountToNext;
  @JsonKey(name: 'progress_percent')
  final int progressPercent;

  Map<String, dynamic> toJson() => _$DashboardRankingToJson(this);
}

@JsonSerializable()
class DashboardData {
  const DashboardData({
    required this.user,
    required this.stats,
    required this.ranking,
    required this.myGiving,
    required this.myReceiving,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);

  final User user;
  final DashboardStats stats;
  final DashboardRanking ranking;
  @JsonKey(name: 'my_giving')
  final List<ContributionSummary> myGiving;
  @JsonKey(name: 'my_receiving')
  final List<ContributionSummary> myReceiving;

  Map<String, dynamic> toJson() => _$DashboardDataToJson(this);
}
