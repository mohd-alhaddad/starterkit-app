import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/onboarding/onboarding_keys.dart';

/// Three-slide intro carousel shown on the very first launch. Tapping "Skip"
/// or finishing the final slide flips [kSeenOnboardingFlag] in local storage
/// and replaces the navigation stack with the login screen, so the user can
/// never accidentally land back here on the next launch.
///
/// Customize the slides by editing [_slides] — each entry is icon + title +
/// subtitle, both translated through LocaleKeys.
@RoutePage()
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;

  late final List<_Slide> _slides = [
    _Slide(
      icon: Icons.rocket_launch_outlined,
      titleKey: LocaleKeys.onboarding_title_1,
      subtitleKey: LocaleKeys.onboarding_body_1,
    ),
    _Slide(
      icon: Icons.tune_rounded,
      titleKey: LocaleKeys.onboarding_title_2,
      subtitleKey: LocaleKeys.onboarding_body_2,
    ),
    _Slide(
      icon: Icons.verified_user_outlined,
      titleKey: LocaleKeys.onboarding_title_3,
      subtitleKey: LocaleKeys.onboarding_body_3,
    ),
  ];

  bool get _isLast => _page == _slides.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    // Mark seen BEFORE navigating so a fast back-swipe can't dodge the flag.
    await ref
        .read(localStorageProvider)
        .insertBool(kSeenOnboardingFlag, true);
    if (!mounted) return;
    context.replaceAllX([const AuthLoginRoute()]);
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: _finish,
                child: Text(LocaleKeys.skip.tr()),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => _SlideView(slide: _slides[i]),
              ),
            ),
            _Dots(count: _slides.length, active: _page),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: context.spaces.spacing400,
              ),
              child: ButtonPrimaryWidget(
                onPressed: _next,
                label: _isLast
                    ? LocaleKeys.get_started.tr()
                    : LocaleKeys.next.tr(),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}

class _Slide {
  const _Slide({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
  });
  final IconData icon;
  final String titleKey;
  final String subtitleKey;
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide});
  final _Slide slide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing600),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120.r,
            height: 120.r,
            decoration: BoxDecoration(
              color: context.colors.primary500.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              slide.icon,
              color: context.colors.primary600,
              size: 56.h,
            ),
          ),
          SizedBox(height: 28.h),
          TextWidget(
            slide.titleKey.tr(),
            style: context.textStyles.displayXLgBold20.copyWith(
              color: context.colors.grey900,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          TextWidget(
            slide.subtitleKey.tr(),
            style: context.textStyles.bodyMdRegular14.copyWith(
              color: context.colors.grey700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.active});
  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            width: i == active ? 22.w : 8.w,
            height: 8.h,
            decoration: BoxDecoration(
              color: i == active
                  ? context.colors.primary600
                  : context.colors.grey300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
