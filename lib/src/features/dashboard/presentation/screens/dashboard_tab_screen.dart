import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';
import 'package:starterkit_mobile/src/features/dashboard/data/models/dashboard_data.dart';
import 'package:starterkit_mobile/src/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:starterkit_mobile/src/features/notifications/presentation/providers/notifications_providers.dart';

@RoutePage()
class DashboardTabScreen extends ConsumerWidget {
  const DashboardTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncDashboard = ref.watch(dashboardProvider);
    return AppScaffold(
      child: RefreshIndicator(
        onRefresh: () async => ref.refresh(dashboardProvider.future),
        child: asyncDashboard.when(
          loading: _buildLoading,
          error: (e, _) => _ErrorState(
            message: e.toString(),
            onRetry: () => ref.invalidate(dashboardProvider),
          ),
          data: _buildContent,
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Skeletonizer(
      child: ListView(
        padding: EdgeInsetsDirectional.all(16),
        children: [
          SizedBox(height: 24.h),
          Container(height: 60.h, color: Colors.grey[100]),
          SizedBox(height: 16.h),
          for (var i = 0; i < 4; i++)
            Container(
              margin: EdgeInsets.symmetric(vertical: 6.h),
              height: 70.h,
              color: Colors.grey[100],
            ),
        ],
      ),
    );
  }

  Widget _buildContent(DashboardData data) {
    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 32),
      children: [
        const _Header(),
        SizedBox(height: 16.h),
        _TotalsGrid(totals: data.totals),
        SizedBox(height: 16.h),
        const _BrowseItemsCard(),
        SizedBox(height: 24.h),
        _SectionTitle(LocaleKeys.recent_users.tr()),
        SizedBox(height: 8.h),
        if (data.recentUsers.isEmpty)
          _Empty(message: LocaleKeys.no_data.tr())
        else
          ...data.recentUsers.map((u) => _RecentUserTile(user: u)),
        SizedBox(height: 24.h),
        _SectionTitle(LocaleKeys.recent_items.tr()),
        SizedBox(height: 8.h),
        if (data.recentItems.isEmpty)
          _Empty(message: LocaleKeys.no_data.tr())
        else
          ...data.recentItems.map((it) => _RecentItemTile(item: it)),
      ],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionStateProvider);
    final name = session?.user.name ?? '';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                LocaleKeys.welcome.tr(),
                style: context.textStyles.bodyMdRegular14.copyWith(
                  color: context.colors.grey700,
                ),
              ),
              SizedBox(height: 4.h),
              TextWidget(
                name,
                style: context.textStyles.displayXLgBold20.copyWith(
                  color: context.colors.grey900,
                ),
              ),
            ],
          ),
        ),
        const _NotificationsBell(),
      ],
    );
  }
}

class _NotificationsBell extends ConsumerWidget {
  const _NotificationsBell();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCount = ref.watch(unreadCountProvider);
    final count = asyncCount.maybeWhen(data: (v) => v, orElse: () => 0);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: LocaleKeys.notifications.tr(),
          icon: Icon(
            Icons.notifications_none_rounded,
            color: context.colors.grey900,
          ),
          onPressed: () => context.pushRoute(const NotificationsRoute()),
        ),
        if (count > 0)
          PositionedDirectional(
            top: 6.r,
            end: 6.r,
            child: Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 5.w,
                vertical: 1.h,
              ),
              constraints: BoxConstraints(minWidth: 16.r, minHeight: 16.r),
              decoration: BoxDecoration(
                color: context.colors.red600,
                borderRadius: BorderRadius.all(context.corners.full),
                border: Border.all(color: context.colors.white, width: 1.5),
              ),
              alignment: AlignmentDirectional.center,
              child: Text(
                count > 99 ? '99+' : '$count',
                style: TextStyle(
                  color: context.colors.white,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _TotalsGrid extends StatelessWidget {
  const _TotalsGrid({required this.totals});
  final DashboardTotals totals;

  @override
  Widget build(BuildContext context) {
    final cards = <_TotalCard>[
      _TotalCard(
        label: LocaleKeys.users_total.tr(),
        value: '${totals.usersTotal}',
        color: context.colors.primary500,
      ),
      _TotalCard(
        label: LocaleKeys.users_today.tr(),
        value: '${totals.usersToday}',
        color: context.colors.green600,
      ),
      _TotalCard(
        label: LocaleKeys.users_week.tr(),
        value: '${totals.usersWeek}',
        color: context.colors.yellow700,
      ),
      _TotalCard(
        label: LocaleKeys.items_total.tr(),
        value: '${totals.itemsTotal}',
        color: context.colors.red600,
      ),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: cards,
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        boxShadow: [
          BoxShadow(
            color: context.colors.grey200.withAlpha(60),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8.r,
            height: 8.r,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(height: 8.h),
          TextWidget(
            label,
            style: context.textStyles.bodySmRegular12.copyWith(
              color: context.colors.grey700,
            ),
            maxLines: 2,
          ),
          SizedBox(height: 4.h),
          TextWidget(
            value,
            style: context.textStyles.displayLgMedium18.copyWith(
              color: context.colors.grey900,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return TextWidget(
      title,
      style: context.textStyles.displayLgMedium18.copyWith(
        color: context.colors.grey900,
      ),
    );
  }
}

class _RecentUserTile extends StatelessWidget {
  const _RecentUserTile({required this.user});
  final DashboardRecentUser user;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h),
      padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: context.colors.primary500.withAlpha(40),
            child: Text(
              user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
              style: TextStyle(color: context.colors.primary600),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  user.name,
                  style: context.textStyles.bodyMdMedium14,
                ),
                SizedBox(height: 2.h),
                TextWidget(
                  user.email,
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: context.colors.grey700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentItemTile extends StatelessWidget {
  const _RecentItemTile({required this.item});
  final DashboardRecentItem item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.white,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: InkWell(
        borderRadius: BorderRadius.all(context.corners.lg),
        onTap: () =>
            context.pushRoute(ItemDetailRoute(itemId: item.id)),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 4.h),
          padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(context.corners.lg),
            border: Border.all(color: context.colors.grey100),
          ),
          child: Row(
            children: [
              Icon(Icons.label_outline,
                  color: context.colors.grey700, size: 22.h),
              SizedBox(width: 12.w),
              Expanded(
                child: TextWidget(
                  item.name,
                  style: context.textStyles.bodyMdMedium14,
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: context.colors.grey500, size: 18.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrowseItemsCard extends StatelessWidget {
  const _BrowseItemsCard();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.white,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: InkWell(
        borderRadius: BorderRadius.all(context.corners.lg),
        onTap: () => context.pushRoute(const ItemsListRoute()),
        child: Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(context.corners.lg),
            border: Border.all(color: context.colors.grey100),
          ),
          child: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: context.colors.primary500.withAlpha(30),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.layers_outlined,
                  color: context.colors.primary600,
                  size: 22.h,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: TextWidget(
                  LocaleKeys.browse_items.tr(),
                  style: context.textStyles.bodyMdMedium14.copyWith(
                    color: context.colors.grey900,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: context.colors.grey500,
                size: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
      child: Center(
        child: TextWidget(
          message,
          style: context.textStyles.bodyMdRegular14.copyWith(
            color: context.colors.grey600,
          ),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              message,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.red600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ButtonPrimaryWidget(
              onPressed: () async => onRetry(),
              label: LocaleKeys.retry.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
