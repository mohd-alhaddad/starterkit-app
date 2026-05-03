import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_summary.dart';
import 'package:starterkit/src/features/dashboard/data/models/dashboard_data.dart';
import 'package:starterkit/src/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:starterkit/src/features/dashboard/presentation/widgets/contribution_card.dart';
import 'package:starterkit/src/features/dashboard/presentation/widgets/ranking_badge.dart';
import 'package:starterkit/src/features/notifications/presentation/providers/notifications_providers.dart';

@RoutePage()
class DashboardTabScreen extends ConsumerStatefulWidget {
  const DashboardTabScreen({super.key});

  @override
  ConsumerState<DashboardTabScreen> createState() => _DashboardTabScreenState();
}

class _DashboardTabScreenState extends ConsumerState<DashboardTabScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          data: (data) => _buildContent(data),
        ),
      ),
      footer: _ActionsFab(),
    );
  }

  Widget _buildLoading() {
    return Skeletonizer(
      child: ListView(
        padding: EdgeInsetsDirectional.all(16),
        children: [
          SizedBox(height: 180.h),
          SizedBox(height: 16.h),
          for (var i = 0; i < 3; i++)
            Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              height: 80.h,
              color: Colors.grey[100],
            ),
        ],
      ),
    );
  }

  Widget _buildContent(DashboardData data) {
    final localeCode = contextLocaleCode();
    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(
        context.spaces.spacing400,
        context.spaces.spacing400,
        context.spaces.spacing400,
        context.spaces.spacing800,
      ),
      children: [
        _Header(name: data.user.name),
        SizedBox(height: 24.h),
        _RankingHero(data: data),
        SizedBox(height: 20.h),
        _StatsRow(stats: data.stats, localeCode: localeCode),
        SizedBox(height: 24.h),
        _GivingReceivingTabs(
          tabController: _tabController,
          giving: data.myGiving,
          receiving: data.myReceiving,
          onCardTap: (id) =>
              context.pushRoute(ContributionDetailRoute(contributionId: id)),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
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

class _RankingHero extends StatelessWidget {
  const _RankingHero({required this.data});
  final DashboardData data;

  Color _tierColor(String? tier, BuildContext context) {
    switch (tier) {
      case 'gold':
        return const Color(0xFFFFD700);
      case 'silver':
        return const Color(0xFFC0C0C0);
      case 'bronze':
        return const Color(0xFFCD7F32);
      default:
        return context.colors.primary500;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _tierColor(data.ranking.tier, context);
    final localeCode = contextLocaleCode();
    final paid = num.tryParse(data.user.totalVerifiedContribution ?? '0') ?? 0;
    final paidLabel = formatSar(paid, localeCode: localeCode);
    final isUnranked = data.ranking.tier == 'none';
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: context.spaces.spacing400,
        vertical: context.spaces.spacing300,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            context.colors.primary500,
            context.colors.primary700,
          ],
        ),
        borderRadius: BorderRadius.all(context.corners.lg),
        boxShadow: [
          BoxShadow(
            color: context.colors.primary500.withAlpha(60),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RankingBadge(tier: data.ranking.tier, size: 60, showLabel: false),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  isUnranked
                      ? LocaleKeys.no_tier_yet.tr()
                      : LocaleKeys.your_ranking.tr(),
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: Colors.white.withAlpha(200),
                  ),
                ),
                SizedBox(height: 2.h),
                TextWidget(
                  isUnranked
                      ? LocaleKeys.start_giving.tr()
                      : data.ranking.tier.toUpperCase(),
                  style: context.textStyles.displayLgMedium18.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 10.h),
                RankingProgressBar(
                  percent: data.ranking.progressPercent,
                  color: color,
                ),
                SizedBox(height: 6.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      '${LocaleKeys.you_gave.tr()}: $paidLabel',
                      style: context.textStyles.bodySmRegular12.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (data.ranking.amountToNext != null &&
                        data.ranking.nextTier != null)
                      Flexible(
                        child: TextWidget(
                          '${LocaleKeys.to_next.tr()}: ${formatSar(data.ranking.amountToNext, localeCode: localeCode)}',
                          style: context.textStyles.bodySmRegular12.copyWith(
                            color: Colors.white.withAlpha(220),
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      size: 14.h,
                      color: Colors.white.withAlpha(220),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: TextWidget(
                        _appreciation(data.ranking.tier),
                        style: context.textStyles.bodySmRegular12.copyWith(
                          color: Colors.white.withAlpha(220),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _appreciation(String tier) {
    switch (tier) {
      case 'gold':
        return LocaleKeys.appreciation_gold.tr();
      case 'silver':
        return LocaleKeys.appreciation_silver.tr();
      case 'bronze':
        return LocaleKeys.appreciation_bronze.tr();
      default:
        return LocaleKeys.appreciation_none.tr();
    }
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats, required this.localeCode});
  final DashboardStats stats;
  final String localeCode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label: LocaleKeys.total_given.tr(),
            value: formatSar(stats.totalGiven, localeCode: localeCode),
            color: context.colors.primary500,
          ),
        ),
        SizedBox(width: 8.h),
        Expanded(
          child: _StatCard(
            label: LocaleKeys.total_received.tr(),
            value: formatSar(stats.totalReceivedVerified, localeCode: localeCode),
            color: context.colors.green600,
          ),
        ),
        SizedBox(width: 8.h),
        Expanded(
          child: _StatCard(
            label: LocaleKeys.pending_acks.tr(),
            value: '${stats.pendingAcknowledgments}',
            color: context.colors.yellow700,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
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
            style: context.textStyles.bodyMdMedium14.copyWith(
              color: context.colors.grey900,
            ),
          ),
        ],
      ),
    );
  }
}

class _GivingReceivingTabs extends StatelessWidget {
  const _GivingReceivingTabs({
    required this.tabController,
    required this.giving,
    required this.receiving,
    required this.onCardTap,
  });

  final TabController tabController;
  final List<ContributionSummary> giving;
  final List<ContributionSummary> receiving;
  final void Function(int) onCardTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: tabController,
          labelColor: context.colors.primary600,
          unselectedLabelColor: context.colors.grey600,
          indicatorColor: context.colors.primary600,
          tabs: [
            Tab(text: LocaleKeys.my_giving.tr()),
            Tab(text: LocaleKeys.my_receiving.tr()),
          ],
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 320.h,
          child: TabBarView(
            controller: tabController,
            children: [
              _StaggeredList(items: giving, onTap: onCardTap),
              _StaggeredList(items: receiving, onTap: onCardTap),
            ],
          ),
        ),
      ],
    );
  }
}

class _StaggeredList extends StatelessWidget {
  const _StaggeredList({required this.items, required this.onTap});
  final List<ContributionSummary> items;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return _EmptyState(message: LocaleKeys.no_data.tr());
    }
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 350 + (index * 60)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, (1 - value) * 24),
                child: child,
              ),
            );
          },
          child: ContributionCard(
            item: items[index],
            onTap: () => onTap(items[index].id),
          ),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextWidget(
        message,
        style: context.textStyles.bodyMdRegular14.copyWith(
          color: context.colors.grey600,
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

class _ActionsFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: ButtonPrimaryWidget(
              onPressed: () => context.pushRoute(const QrScanRoute()),
              label: LocaleKeys.scan_qr.tr(),
              prefixIcon: Icon(
                Icons.qr_code_scanner_rounded,
                color: context.colors.white,
                size: 20.h,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ButtonPrimaryWidget(
              onPressed: () => context.pushRoute(const ContributionCreateRoute()),
              label: LocaleKeys.new_contribution.tr(),
              prefixIcon: Icon(
                Icons.add_circle_outline_rounded,
                color: context.colors.white,
                size: 20.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
