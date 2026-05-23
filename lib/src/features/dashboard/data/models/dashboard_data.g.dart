// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) =>
    DashboardData(
      // Backend `safeTotals` always returns a map; if it ever drops to null
      // (older API version, partial migration), fall back to zeros so the
      // dashboard doesn't blank.
      totals: json['totals'] is Map<String, dynamic>
          ? DashboardTotals.fromJson(json['totals'] as Map<String, dynamic>)
          : const DashboardTotals(
              usersTotal: 0,
              usersToday: 0,
              usersWeek: 0,
              usersMonth: 0,
              itemsTotal: 0,
            ),
      recentUsers: (json['recent_users'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(DashboardRecentUser.fromJson)
              .toList() ??
          const [],
      recentItems: (json['recent_items'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(DashboardRecentItem.fromJson)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DashboardDataToJson(DashboardData instance) =>
    <String, dynamic>{
      'totals': instance.totals.toJson(),
      'recent_users': instance.recentUsers.map((e) => e.toJson()).toList(),
      'recent_items': instance.recentItems.map((e) => e.toJson()).toList(),
    };

DashboardTotals _$DashboardTotalsFromJson(Map<String, dynamic> json) =>
    DashboardTotals(
      usersTotal: (json['users_total'] as num?)?.toInt() ?? 0,
      usersToday: (json['users_today'] as num?)?.toInt() ?? 0,
      usersWeek: (json['users_week'] as num?)?.toInt() ?? 0,
      usersMonth: (json['users_month'] as num?)?.toInt() ?? 0,
      itemsTotal: (json['items_total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DashboardTotalsToJson(DashboardTotals instance) =>
    <String, dynamic>{
      'users_total': instance.usersTotal,
      'users_today': instance.usersToday,
      'users_week': instance.usersWeek,
      'users_month': instance.usersMonth,
      'items_total': instance.itemsTotal,
    };

DashboardRecentUser _$DashboardRecentUserFromJson(Map<String, dynamic> json) =>
    DashboardRecentUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$DashboardRecentUserToJson(
        DashboardRecentUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'created_at': instance.createdAt,
    };

DashboardRecentItem _$DashboardRecentItemFromJson(Map<String, dynamic> json) =>
    DashboardRecentItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$DashboardRecentItemToJson(
        DashboardRecentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'created_at': instance.createdAt,
    };
