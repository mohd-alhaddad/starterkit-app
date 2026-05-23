import 'dart:io';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' as intl;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit_mobile/src/config/app_auto_router_observer.dart';
import 'package:starterkit_mobile/src/config/app_deep_links.dart';
import 'package:starterkit_mobile/src/config/app_router.dart';
import 'package:starterkit_mobile/src/config/themes/app_design_system.dart';
import 'package:starterkit_mobile/src/config/themes/app_theme.dart';
import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:starterkit_mobile/src/core/providers/language_state.dart';
import 'package:starterkit_mobile/src/core/providers/theme_notifier.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);
    final asyncThemeMode = ref.watch(themeProvider);
    // Default to light until the persisted choice loads. `themeProvider` is an
    // AsyncNotifier reading SharedPreferences in build(); first frame is
    // loading. Treating loading == light avoids a dark-flash for fresh installs.
    final appThemeMode = asyncThemeMode.maybeWhen(
      data: (m) => m,
      orElse: () => AppThemeMode.light,
    );
    final themeMode = appThemeMode == AppThemeMode.dark
        ? ThemeMode.dark
        : ThemeMode.light;

    intl.Intl.defaultLocale = context.locale.languageCode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(languageStateProvider.notifier)
          .init(context.locale.languageCode);
    });

    // Build BOTH theme instances so MaterialApp can swap without rebuilding the
    // tree, and pick the matching one for AppDesignSystem (the inherited widget
    // that backs `context.colors`, `context.spaces`, etc.).
    final lightTheme = AppTheme.light();
    final darkTheme = AppTheme.dark();
    final activeTheme = themeMode == ThemeMode.dark ? darkTheme : lightTheme;

    return AppDesignSystem(
      appTheme: activeTheme,
      builder: (context) => SkeletonizerConfig(
        data: SkeletonizerConfigData(
          effect: ShimmerEffect(
            baseColor: activeTheme.colors.grey100,
            highlightColor: activeTheme.colors.grey50,
            duration: const Duration(milliseconds: 1100),
          ),
        ),
        child: MaterialApp.router(
          routerConfig: appRouter.config(
            navigatorObservers: () => [AppAutoRouterObserver()],
            rebuildStackOnDeepLink: true,
            // `transformDeepLink` maps incoming https:// + custom-scheme URLs
            // to typed route stacks (verify-email, reset-password, etc.).
            // Keep this dumb — all the URL parsing logic lives in
            // `app_deep_links.dart` so it can be unit-tested without Flutter.
            deepLinkTransformer: (uri) async {
              return SynchronousFuture(transformDeepLink(uri));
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
          theme: lightTheme.themeData,
          darkTheme: darkTheme.themeData,
          themeMode: themeMode,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
        ),
      ),
    );
  }
}
