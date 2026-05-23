import 'package:json_annotation/json_annotation.dart';

part 'dashboard_data.g.dart';

/// Mirrors `App\Http\Controllers\Api\V1\DashboardController::summary()`.
///
/// Generic shape used by the starter kit:
///   - `totals`: a map of key → int counters
///   - `recent_users`: latest 5 user signups
///   - `recent_items`: latest 5 items (replace with your own resource list)
///
/// Add your own sections as fields here AND as `safe*` methods on
/// DashboardController so a partial failure can't blank the whole dashboard.
@JsonSerializable()
class DashboardData {
  const DashboardData({
    required this.totals,
    required this.recentUsers,
    required this.recentItems,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);

  final DashboardTotals totals;
  @JsonKey(name: 'recent_users')
  final List<DashboardRecentUser> recentUsers;
  @JsonKey(name: 'recent_items')
  final List<DashboardRecentItem> recentItems;

  Map<String, dynamic> toJson() => _$DashboardDataToJson(this);
}

@JsonSerializable()
class DashboardTotals {
  const DashboardTotals({
    required this.usersTotal,
    required this.usersToday,
    required this.usersWeek,
    required this.usersMonth,
    required this.itemsTotal,
  });

  factory DashboardTotals.fromJson(Map<String, dynamic> json) =>
      _$DashboardTotalsFromJson(json);

  @JsonKey(name: 'users_total')
  final int usersTotal;
  @JsonKey(name: 'users_today')
  final int usersToday;
  @JsonKey(name: 'users_week')
  final int usersWeek;
  @JsonKey(name: 'users_month')
  final int usersMonth;
  @JsonKey(name: 'items_total')
  final int itemsTotal;

  Map<String, dynamic> toJson() => _$DashboardTotalsToJson(this);
}

@JsonSerializable()
class DashboardRecentUser {
  const DashboardRecentUser({
    required this.id,
    required this.name,
    required this.email,
    this.createdAt,
  });

  factory DashboardRecentUser.fromJson(Map<String, dynamic> json) =>
      _$DashboardRecentUserFromJson(json);

  final int id;
  final String name;
  final String email;
  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$DashboardRecentUserToJson(this);
}

@JsonSerializable()
class DashboardRecentItem {
  const DashboardRecentItem({
    required this.id,
    required this.name,
    this.createdAt,
  });

  factory DashboardRecentItem.fromJson(Map<String, dynamic> json) =>
      _$DashboardRecentItemFromJson(json);

  final int id;
  final String name;
  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$DashboardRecentItemToJson(this);
}
