import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterkit_mobile/src/config/app_route_transitions.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/config/auth_guard.dart';
import 'package:starterkit_mobile/src/config/duplicate_guard.dart';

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
        AutoRoute(page: ProfileTabRoute.page, type: noTransition),
        AutoRoute(page: SettingsTabRoute.page, type: noTransition),
      ],
    ),
    AutoRoute(page: NotificationsRoute.page),
    AutoRoute(page: ChangePasswordRoute.page),
    AutoRoute(page: PrivacyPolicyRoute.page),
    AutoRoute(page: TermsOfServiceRoute.page),
    // Deep-link targets — see `transformDeepLink` in `app_deep_links.dart`.
    // Explicit paths so the transformer can build URLs that match by name.
    AutoRoute(page: ResetPasswordRoute.page, path: '/reset-password'),
    AutoRoute(page: VerifyEmailRoute.page, path: '/verify-email'),

    // Items — copy this block as the template for new resources. The list
    // accepts no params; detail/form take an `itemId` arg (null on the form
    // route = create).
    AutoRoute(page: ItemsListRoute.page),
    AutoRoute(page: ItemDetailRoute.page),
    AutoRoute(page: ItemFormRoute.page),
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
