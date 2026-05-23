import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.ref);

  final Ref ref;

  static const _publicRoutes = {
    SplashRoute.name,
    OnboardingRoute.name,
    AuthLoginRoute.name,
    AuthRegisterRoute.name,
    ForgotPasswordRoute.name,
  };

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final session = ref.read(sessionStateProvider);
    final routeName = resolver.route.name;
    final isPublic = _publicRoutes.contains(routeName);

    if (session != null) {
      if (routeName == SplashRoute.name ||
          routeName == AuthLoginRoute.name ||
          routeName == AuthRegisterRoute.name) {
        router.replaceAll([const AppShellRoute()]);
        return;
      }
      resolver.next();
      return;
    }

    if (isPublic) {
      resolver.next();
      return;
    }

    router.replaceAll([const AuthLoginRoute()]);
  }
}
