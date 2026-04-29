
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';
import 'package:starterkit/src/features/dashboard/presentation/views/widgets/dashboard_widgets.dart';
import 'package:starterkit/src/features/home/presentation/views/widgets/bottom_navigation_tabs_widget.dart';

@RoutePage()
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionStateProvider);
    return const WrapperConfirmCloseAppWidget(
      child: Stack(
        children: [
          AutoRouter(),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavigationTabsWidget(),
          ),
        ],
      ),
    );
  }

}
