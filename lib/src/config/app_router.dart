import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterkit/src/config/app_route_transitions.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/config/auth_guard.dart';
import 'package:starterkit/src/config/duplicate_guard.dart';

part 'app_router.g.dart';

@riverpod
AppRouter appRouter(Ref ref) => AppRouter(ref: ref);

@AutoRouterConfig()
final class AppRouter extends RootStackRouter {
  AppRouter({required this.ref}) : super(navigatorKey: Routers.navigatorKey);

  final Ref ref;

  @override
  RouteType get defaultRouteType => appSlideFadeRoute;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: AuthLoginRoute.page),
    AutoRoute(page: AuthRegisterRoute.page),
    AutoRoute(page: ForgotPasswordRoute.page),
    AutoRoute(
      page: AppShellRoute.page,
      children: [
        AutoRoute(
          page: DashboardTabRoute.page,
          initial: true,
          type: noTransition,
        ),
        AutoRoute(page: ContributionsTabRoute.page, type: noTransition),
        AutoRoute(page: AcknowledgmentsTabRoute.page, type: noTransition),
        AutoRoute(page: ProfileTabRoute.page, type: noTransition),
      ],
    ),
    AutoRoute(page: ContributionDetailRoute.page),
    AutoRoute(page: ContributionCreateRoute.page),
    AutoRoute(page: PaymentCreateRoute.page),
    AutoRoute(page: PaymentDetailRoute.page),
    AutoRoute(page: QrScanRoute.page),
    AutoRoute(page: NotificationsRoute.page),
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
