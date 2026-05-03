import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/payments/presentation/providers/payments_list_provider.dart';

@RoutePage()
class AcknowledgmentsTabScreen extends ConsumerWidget {
  const AcknowledgmentsTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncList = ref.watch(myAcknowledgmentsProvider);
    return AppScaffold(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.spaces.spacing400,
          context.spaces.spacing400,
          context.spaces.spacing400,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              LocaleKeys.acknowledgments.tr(),
              style: context.textStyles.displayXLgBold20.copyWith(
                color: context.colors.grey900,
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async =>
                    ref.refresh(myAcknowledgmentsProvider.future),
                child: asyncList.when(
                  loading: () => Skeletonizer(
                    child: ListView.separated(
                      itemCount: 5,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (_, __) => Container(
                        height: 80.h,
                        color: Colors.grey[100],
                      ),
                    ),
                  ),
                  error: (e, _) => CustomErrorWidget(
                    errorMessage: e is Failure
                        ? e.errorMsg
                        : LocaleKeys.something_went_wrong.tr(),
                    retryButtonLabel: LocaleKeys.retry.tr(),
                    onRetry: () =>
                        ref.invalidate(myAcknowledgmentsProvider),
                  ),
                  data: (page) {
                    if (page.items.isEmpty) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(height: 32.h),
                          EmptyStateWidget(
                            icon: Icons.fact_check_outlined,
                            title: LocaleKeys.no_pending_acks.tr(),
                          ),
                        ],
                      );
                    }
                    return ListView.separated(
                      itemCount: page.items.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final p = page.items[index];
                        return TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: Duration(milliseconds: 350 + index * 60),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, child) => Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * 20),
                              child: child,
                            ),
                          ),
                          child: InkWell(
                            onTap: () => context.pushRoute(
                              PaymentDetailRoute(paymentId: p.id),
                            ),
                            child: Container(
                              padding: EdgeInsetsDirectional.all(
                                context.spaces.spacing400,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.white,
                                borderRadius:
                                    BorderRadius.all(context.corners.lg),
                                border:
                                    Border.all(color: context.colors.grey100),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(
                                          p.contributionTitle,
                                          style: context
                                              .textStyles.bodyMdMedium14,
                                        ),
                                        SizedBox(height: 4.h),
                                        TextWidget(
                                          formatSar(
                                            p.amount,
                                            localeCode: contextLocaleCode(),
                                          ),
                                          style: context
                                              .textStyles.bodySmRegular12
                                              .copyWith(
                                            color: context.colors.primary700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right,
                                    color: context.colors.grey500,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
