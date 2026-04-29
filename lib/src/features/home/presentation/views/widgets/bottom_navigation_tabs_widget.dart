import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/features/home/data/bottom_navbar_item.dart';
import 'package:starterkit/src/features/home/presentation/views/screens/main_home_layout_screen.dart';
import 'package:starterkit/src/features/home/presentation/views/widgets/bottom_navigation_bar_widget.dart';

class BottomNavigationTabsWidget extends ConsumerStatefulWidget {
  const BottomNavigationTabsWidget({super.key, this.backColor});

  final Color? backColor;

  @override
  ConsumerState<BottomNavigationTabsWidget> createState() => _BottomNavigationTabsWidgetState();
}

class _BottomNavigationTabsWidgetState extends ConsumerState<BottomNavigationTabsWidget> {
  @override
  Widget build(BuildContext context) {
    ref.watch(navigationNotifyProvider);
    final syncItems = [
      BottomNavbarItem(
        route: 'dashboard',
        icon: Assets.icons.home01.path,
        selectedIcon: Assets.icons.home01Selected.path,
      ),
      BottomNavbarItem(
        route: 'profile',
        icon: Assets.images.defaultProfile.path,
        selectedIcon: Assets.images.defaultProfileSelected.path,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Expanded(child: _buildNavigationBar(context, syncItems))],
    );
  }

  Widget _buildNavigationBar(BuildContext context, List<BottomNavbarItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.white,
        border: Border(top: BorderSide(color: context.colors.grey100)),
      ),
      padding: EdgeInsets.symmetric(horizontal: context.spaces.paddingXl),
      child: Row(
        children: [
          ...items.map((item) {
            return Expanded(
              child: NavigationItemWidget(
                item: item,

                onTap: () {
                  if (item.route.isNotEmpty) {
                    context.navigateToXPath(item.route);
                  }
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
