import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/gen/assets.gen.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/core/providers/connectivity_provider.dart';
import 'package:starterkit_mobile/src/core/services/local_notification_service.dart';
import 'package:starterkit_mobile/src/core/utils/global_function.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/installation_id_state.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';
import 'package:starterkit_mobile/src/features/onboarding/onboarding_keys.dart';

@RoutePage()
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _init();
  }

  Future<void> _init() async {
    await ref.read(installationIdStateProvider.future);
    final storage = ref.read(localStorageProvider);
    await storage.init();

    await Future.wait([
      tryCatch(() => ref.read(sessionStateProvider.notifier).startUpApp()),
    ]);

    await LocalNotificationService.instance.requestPermissions();

    ref.read(connectivityStatusProvider);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    final hasSession = ref.read(sessionStateProvider) != null;
    final seenOnboarding = storage.getBool(kSeenOnboardingFlag) ?? false;

    // Routing priority:
    //   1. Already logged in?    → app shell
    //   2. First launch ever?    → onboarding (which then routes to login)
    //   3. Cold launch, signed out → login
    if (hasSession) {
      context.replaceRoute(const AppShellRoute());
    } else if (!seenOnboarding) {
      context.replaceRoute(const OnboardingRoute());
    } else {
      context.replaceRoute(const AuthLoginRoute());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundWidget: const ContainerGradientBg(),
      child: Center(
        child: FadeTransition(
          opacity: _controller,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
            ),
            child: Assets.images.greenLogo.image(
              width: 132.h,
              height: 180.h,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
