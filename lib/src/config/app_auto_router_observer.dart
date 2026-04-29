import 'package:auto_route/auto_route.dart';
import 'package:flutter/src/widgets/navigator.dart';

class AppAutoRouterObserver extends AutoRouterObserver {
  AppAutoRouterObserver();


  // only override to observer tab routes
  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    print('Route popped: ${route.settings.name}');
    super.didPop(route, previousRoute);
  }
}
