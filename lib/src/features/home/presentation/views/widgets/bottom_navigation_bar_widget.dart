import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/home/data/bottom_navbar_item.dart';

class NavigationItemWidget extends StatelessWidget {
  const NavigationItemWidget({
    required this.item,
    required this.onTap,
    super.key,
  });

  final BottomNavbarItem item;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final currentPath = context.router.currentPath.replaceAll(
          '/main/home/',
          '',
        );

        final path = item.route.isEmpty ? 'dashboard' : item.route;

        final isSelected = currentPath == path;
        return InkWell(
          onTap: onTap,
          child: Ink(
            height: 60.h,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FittedBox(
                    child: Center(
                      child: ImageWidget(
                        isSelected ? item.selectedIcon : item.icon,
                        width: 24.h,
                        height: 24.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
