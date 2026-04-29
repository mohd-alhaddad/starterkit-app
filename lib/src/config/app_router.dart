import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/config/auth_guard.dart';
import 'package:starterkit/src/config/duplicate_guard.dart';
import 'package:starterkit/src/features/home/presentation/views/screens/routes.dart'
as home;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@riverpod
AppRouter appRouter(Ref ref) => AppRouter(ref: ref);

/// Main router configuration for the starterkit app.
/// Uses auto_route for type-safe navigation with route guards and nested routing.
@AutoRouterConfig()
final class AppRouter extends RootStackRouter {
  AppRouter({required this.ref}) : super(navigatorKey: Routers.navigatorKey);
  final Ref ref;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: AuthLoginRoute.page),
    ...home.Routes().routes,
  ];

  @override
  late final List<AutoRouteGuard> guards = [
    DuplicateGuard(),
    AuthGuard(ref),
  ];
}

final class Routers {
  Routers._();

  static final navigatorKey = GlobalKey<NavigatorState>();
}
