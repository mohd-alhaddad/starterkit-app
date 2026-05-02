import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

@RoutePage()
class AppShellScreen extends ConsumerWidget {
  const AppShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AutoTabsScaffold(
      routes: const [
        DashboardTabRoute(),
        ContributionsTabRoute(),
        AcknowledgmentsTabRoute(),
        ProfileTabRoute(),
      ],
      transitionBuilder: (context, child, animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      bottomNavigationBuilder: (_, tabsRouter) {
        return _AppShellBottomBar(
          activeIndex: tabsRouter.activeIndex,
          onTap: tabsRouter.setActiveIndex,
        );
      },
    );
  }
}

class _AppShellBottomBar extends StatelessWidget {
  const _AppShellBottomBar({required this.activeIndex, required this.onTap});

  final int activeIndex;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(
        icon: Assets.icons.home01.path,
        label: LocaleKeys.tab_dashboard.tr(),
      ),
      _NavItem(
        icon: Assets.icons.layoutGrid.path,
        label: LocaleKeys.tab_contributions.tr(),
      ),
      _NavItem(
        icon: Assets.icons.checkmarkCircle01.path,
        label: LocaleKeys.tab_acknowledgments.tr(),
      ),
      _NavItem(
        icon: Assets.icons.userAccount.path,
        label: LocaleKeys.tab_profile.tr(),
      ),
    ];
    return Container(
      decoration: BoxDecoration(
        color: context.colors.white,
        boxShadow: [
          BoxShadow(
            color: context.colors.grey200.withAlpha(120),
            blurRadius: 20,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: context.spaces.spacing400,
            vertical: context.spaces.spacing200,
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _BottomTabButton(
                    item: items[i],
                    isActive: i == activeIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.icon, required this.label});
  final String icon;
  final String label;
}

class _BottomTabButton extends StatelessWidget {
  const _BottomTabButton({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  final _NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? context.colors.primary600
        : context.colors.grey500;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsetsDirectional.symmetric(
          vertical: context.spaces.spacing200,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 220),
              scale: isActive ? 1.1 : 1,
              child: ImageSvgAsset(item.icon, width: 22.h, height: 22.h, color: color),
            ),
            SizedBox(height: 4.h),
            Text(
              item.label,
              style: context.textStyles.bodySmRegular12.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
