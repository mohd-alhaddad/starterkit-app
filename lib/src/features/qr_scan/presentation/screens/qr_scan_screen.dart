import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';

@RoutePage()
class QrScanScreen extends ConsumerStatefulWidget {
  const QrScanScreen({super.key});

  @override
  ConsumerState<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends ConsumerState<QrScanScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _loading = false;
  late final AnimationController _scanAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    _scanAnim.dispose();
    super.dispose();
  }

  Future<void> _resolve(String code) async {
    if (code.trim().isEmpty) return;
    setState(() => _loading = true);
    final repo = ref.read(contributionsRepositoryProvider);
    final either = await repo.resolveQr(code.trim());
    if (!mounted) return;
    setState(() => _loading = false);
    if (either.isRight) {
      context.replaceRoute(
        ContributionDetailRoute(contributionId: either.right.id),
      );
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.scan_qr.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: context.colors.grey100,
                  borderRadius: BorderRadius.all(context.corners.lg),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.qr_code_2,
                      size: 96.h,
                      color: context.colors.grey400,
                    ),
                    AnimatedBuilder(
                      animation: _scanAnim,
                      builder: (context, _) {
                        return Positioned(
                          top: _scanAnim.value * 200.h,
                          left: 24.w,
                          right: 24.w,
                          child: Container(
                            height: 2.h,
                            color: context.colors.primary500,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextWidget(
              LocaleKeys.qr_manual_hint.tr(),
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.grey700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            TextFieldWidget(
              controller: _controller,
              labelText: LocaleKeys.qr_code.tr(),
              prefixIcon: Icon(
                Icons.qr_code_2_rounded,
                color: context.colors.grey700,
                size: 20.h,
              ),
            ),
            SizedBox(height: 12.h),
            ButtonPrimaryWidget(
              isLoading: _loading,
              onPressed: () => _resolve(_controller.text),
              label: LocaleKeys.submit.tr(),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: context.colors.white,
                size: 20.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
