import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

@RoutePage()
class MainHomeLayoutScreen extends ConsumerStatefulWidget {
  const MainHomeLayoutScreen({super.key});

  @override
  ConsumerState<MainHomeLayoutScreen> createState() =>
      _MainHomeLayoutScreenState();
}

class _MainHomeLayoutScreenState extends ConsumerState<MainHomeLayoutScreen> {
  @override
  Widget build(BuildContext context) {
    ref.watch(navigationNotifyProvider);

    return WrapperConfirmCloseAppWidget(
      child: AppScaffold(
        useTopSafeArea: false,
        child: AutoRouter(
          navigatorObservers: () => [NavigationNotifyObserver(ref)],
        ),
      ),
    );
  }
}

final navigationNotifyProvider = StateProvider<int>((ref) => 0);

class NavigationNotifyObserver extends AutoRouterObserver {
  NavigationNotifyObserver(this.ref);

  final WidgetRef ref;

  void _triggerUpdate() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final current = ref.read(navigationNotifyProvider);
        ref.read(navigationNotifyProvider.notifier).state = current + 1;
      } catch (_) {}
    });
  }

  @override
  void didPush(Route route, Route? previousRoute) => _triggerUpdate();

  @override
  void didPop(Route route, Route? previousRoute) {
    _triggerUpdate();
    if (previousRoute == null) {
      route.navigator?.context.replaceRoute(const DashboardRoute());
    }
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) => _triggerUpdate();
}
