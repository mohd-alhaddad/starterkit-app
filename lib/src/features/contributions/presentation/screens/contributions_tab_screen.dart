import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/presentation/providers/contributions_list_provider.dart';
import 'package:starterkit/src/features/dashboard/presentation/widgets/contribution_card.dart';

@RoutePage()
class ContributionsTabScreen extends ConsumerWidget {
  const ContributionsTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncList = ref.watch(contributionsListProvider);
    final filter = ref.watch(contributionsFilterStateProvider);
    final notifier = ref.read(contributionsFilterStateProvider.notifier);
    return AppScaffold(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.spaces.spacing400,
          context.spaces.spacing400,
          context.spaces.spacing400,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              LocaleKeys.contributions.tr(),
              style: context.textStyles.displayXLgBold20.copyWith(
                color: context.colors.grey900,
              ),
            ),
            SizedBox(height: 12.h),
            _Filters(
              filter: filter,
              onMineChange: (mine) => notifier.update(filter.copyWith(mine: mine)),
              onVisibilityChange: (v) => notifier.update(
                filter.copyWith(visibility: v, clearVisibility: v == null),
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => ref.refresh(contributionsListProvider.future),
                child: asyncList.when(
                  loading: () => Skeletonizer(
                    child: ListView.separated(
                      itemCount: 6,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (_, __) => Container(
                        height: 100.h,
                        color: Colors.grey[100],
                      ),
                    ),
                  ),
                  error: (e, _) => CustomErrorWidget(
                    errorMessage: _readableError(e),
                    retryButtonLabel: LocaleKeys.retry.tr(),
                    onRetry: () => ref.invalidate(contributionsListProvider),
                  ),
                  data: (page) {
                    if (page.items.isEmpty) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(height: 32.h),
                          EmptyStateWidget(
                            icon: Icons.handshake_outlined,
                            title: LocaleKeys.no_contributions_yet.tr(),
                            subtitle: LocaleKeys.create_first_contribution.tr(),
                            actionLabel: LocaleKeys.create.tr(),
                            actionIcon: Icons.add_circle_outline_rounded,
                            onAction: () => context.pushRoute(
                              const ContributionCreateRoute(),
                            ),
                          ),
                        ],
                      );
                    }
                    return ListView.separated(
                      itemCount: page.items.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final item = page.items[index];
                        return TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: Duration(milliseconds: 350 + (index * 60)),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, child) => Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * 20),
                              child: child,
                            ),
                          ),
                          child: ContributionCard(
                            item: item,
                            heroPrefix: 'list',
                            onTap: () => context.pushRoute(
                              ContributionDetailRoute(contributionId: item.id),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters({
    required this.filter,
    required this.onMineChange,
    required this.onVisibilityChange,
  });

  final ContributionsFilter filter;
  final void Function(String) onMineChange;
  final void Function(String?) onVisibilityChange;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _Pill(
          label: LocaleKeys.filter_all.tr(),
          selected: filter.mine == 'all',
          onTap: () => onMineChange('all'),
        ),
        _Pill(
          label: LocaleKeys.filter_created.tr(),
          selected: filter.mine == 'created',
          onTap: () => onMineChange('created'),
        ),
        _Pill(
          label: LocaleKeys.filter_beneficiary.tr(),
          selected: filter.mine == 'beneficiary',
          onTap: () => onMineChange('beneficiary'),
        ),
        _Pill(
          label: LocaleKeys.filter_contributor.tr(),
          selected: filter.mine == 'contributor',
          onTap: () => onMineChange('contributor'),
        ),
        _Pill(
          label: LocaleKeys.filter_open.tr(),
          selected: filter.visibility == 'open',
          onTap: () => onVisibilityChange(filter.visibility == 'open' ? null : 'open'),
        ),
        _Pill(
          label: LocaleKeys.filter_private.tr(),
          selected: filter.visibility == 'private',
          onTap: () => onVisibilityChange(filter.visibility == 'private' ? null : 'private'),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.all(context.corners.full),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.h,
          vertical: 6.h,
        ),
        decoration: BoxDecoration(
          color: selected
              ? context.colors.primary500
              : context.colors.grey100,
          borderRadius: BorderRadius.all(context.corners.full),
        ),
        child: TextWidget(
          label,
          style: context.textStyles.bodySmRegular12.copyWith(
            color: selected ? Colors.white : context.colors.grey800,
          ),
        ),
      ),
    );
  }
}

String _readableError(Object e) {
  if (e is Failure) return e.errorMsg;
  return e.toString();
}
