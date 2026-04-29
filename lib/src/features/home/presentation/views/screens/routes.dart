import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:starterkit/src/config/app_router.gr.dart';

export 'home_screen.dart';
export 'routes.gr.dart';

@AutoRouterConfig(
  generateForDir: ['lib/src/features/home/presentation/views/screens'],
)
final class Routes extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      path: '/main',
      page: MainHomeLayoutRoute.page,
      children: [
        AutoRoute(
          path: 'home',
          page: HomeRoute.page,
          type: _customRouteType,
          initial: true,
          children: [
            AutoRoute(
              path: 'dashboard',
              page: DashboardRoute.page,
              type: _customRouteType,
              initial: true,
            ),
            AutoRoute(
              path: 'profile',
              page: ProfileRoute.page,
              type: _customRouteType,
            ),
            /// todo add here dashboard bottom navigation routes

          ],
        ),

      ],
    ),
  ];

  RouteType get _customRouteType => RouteType.custom(
    duration: Duration.zero,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        child,
  );

  static final routerKey = GlobalKey<AutoRouterState>();
}
