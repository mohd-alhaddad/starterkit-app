import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/di/injection_container.dart';
import 'package:starterkit/src/core/providers/connectivity_provider.dart';
import 'package:starterkit/src/core/providers/shift_notification_state.dart';
import 'package:starterkit/src/core/services/local_notification_service.dart';
import 'package:starterkit/src/core/utils/global_function.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/auth/presentation/providers/installation_id_state.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';

@RoutePage()
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await ref.read(installationIdStateProvider.future);
    await ref.read(localStorageProvider).init();

    await Future.wait([
      tryCatch(() => ref.read(sessionStateProvider.notifier).startUpApp()),
    ]);

    await LocalNotificationService.instance.requestPermissions();

    ref..read(connectivityStatusProvider)
    ..read(shiftNotificationStateProvider);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    context.replaceRoute(const AuthLoginRoute());
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundWidget: const ContainerGradientBg(),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: double.infinity),

          Assets.images.starterkitlogo1.image(width: 112.h, height: 89.h),

          const SizedBox(width: double.infinity),
        ],
      ),
    );
  }
}
