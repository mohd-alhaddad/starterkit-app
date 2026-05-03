import 'dart:io';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' as intl;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit/src/config/app_auto_router_observer.dart';
import 'package:starterkit/src/config/app_router.dart';
import 'package:starterkit/src/config/themes/app_design_system.dart';
import 'package:starterkit/src/config/themes/app_theme.dart';
import 'package:starterkit/src/core/providers/language_state.dart';
import 'package:starterkit/src/core/providers/theme_notifier.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);
    ref.watch(themeProvider);

    intl.Intl.defaultLocale = context.locale.languageCode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(languageStateProvider.notifier)
          .init(context.locale.languageCode);
    });

    final theme = AppTheme();

    return AppDesignSystem(
      appTheme: theme,
      builder: (context) => SkeletonizerConfig(
        data: SkeletonizerConfigData(
          effect: ShimmerEffect(
            baseColor: const Color(0xFFE6E6E6),
            highlightColor: const Color(0xFFF4F4F4),
            duration: const Duration(milliseconds: 1100),
          ),
        ),
        child: MaterialApp.router(
          routerConfig: appRouter.config(
            navigatorObservers: () => [AppAutoRouterObserver()],
            rebuildStackOnDeepLink: true,
            deepLinkTransformer: (uri) async {
              return SynchronousFuture(uri);
            },
          ),
          builder: (context, widget) {
            if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
              return widget ?? const SizedBox();
            }
            return widget ?? const SizedBox();
          },
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          theme: theme.themeData,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          themeMode: ThemeMode.light,
        ),
      ),
    );
  }
}
