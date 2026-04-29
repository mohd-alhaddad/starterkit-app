import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';

/// - If the user is not authenticated, and first open the app then redirect to splash then AuthLogin
/// - If the user is not authenticated by press on logout button then AuthLogin
/// if the user is and authenticated and first open the app => splash then home

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.ref);

  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final session = ref.read(sessionStateProvider);

    final isSplash = resolver.route.name == SplashRoute.name;
    final isLogin = resolver.route.name == AuthLoginRoute.name;

    // -------------------------------
    // 🚀 Case 1: User is authenticated
    // -------------------------------
    if (session != null) {
      // Trying to open splash or login? → Skip directly to home
      if (isSplash || isLogin) {
        router.replaceAll([const HomeRoute()]);
        return;
      }

      // Allow navigation for all protected routes
      resolver.next();
      return;
    }

    // -------------------------------
    // ❌ Case 2: User is NOT authenticated
    // -------------------------------

    // Splash and Login are always allowed
    if (isSplash || isLogin) {
      resolver.next();
      return;
    }

    // Any protected route → send to login
    router.replaceAll([const AuthLoginRoute()]);
  }
}
