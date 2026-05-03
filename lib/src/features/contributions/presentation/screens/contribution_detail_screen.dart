import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_resource.dart';
import 'package:starterkit/src/features/contributions/presentation/providers/contribution_detail_provider.dart';
import 'package:starterkit/src/features/contributions/presentation/widgets/qr_share_card.dart';
import 'package:starterkit/src/core/network/error/failure.dart';

@RoutePage()
class ContributionDetailScreen extends ConsumerWidget {
  const ContributionDetailScreen({required this.contributionId, super.key});

  final int contributionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncDetail = ref.watch(contributionDetailProvider(contributionId));
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.contribution_details.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: asyncDetail.when(
        loading: () => Skeletonizer(child: _Skeleton()),
        error: (e, _) => CustomErrorWidget(
          errorMessage: e is Failure
              ? e.errorMsg
              : LocaleKeys.something_went_wrong.tr(),
          retryButtonLabel: LocaleKeys.retry.tr(),
          onRetry: () => ref.invalidate(contributionDetailProvider(contributionId)),
        ),
        data: (item) => _Content(item: item, ref: ref),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.item, required this.ref});

  final ContributionResource item;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final localeCode = contextLocaleCode();
    final percent = item.progressPercent.clamp(0, 100);
    return ListView(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      children: [
        Hero(
          tag: 'list-title-${item.id}',
          flightShuttleBuilder: (_, __, ___, ____, _____) => Material(
            color: Colors.transparent,
            child: TextWidget(
              item.title,
              style: context.textStyles.displayXLgBold20.copyWith(
                color: context.colors.grey900,
              ),
            ),
          ),
          child: TextWidget(
            item.title,
            style: context.textStyles.displayXLgBold20.copyWith(
              color: context.colors.grey900,
            ),
          ),
        ),
        if (item.description != null) ...[
          SizedBox(height: 8.h),
          TextWidget(
            item.description,
            style: context.textStyles.bodyMdRegular14.copyWith(
              color: context.colors.grey700,
            ),
          ),
        ],
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.all(context.corners.lg),
            boxShadow: [
              BoxShadow(
                color: context.colors.grey200.withAlpha(60),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    LocaleKeys.progress.tr(),
                    style: context.textStyles.bodyMdMedium14,
                  ),
                  TextWidget('$percent%', style: context.textStyles.bodyMdMedium14),
                ],
              ),
              SizedBox(height: 8.h),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: percent / 100),
                duration: const Duration(milliseconds: 1100),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return ClipRRect(
                    borderRadius: BorderRadius.all(context.corners.full),
                    child: Stack(
                      children: [
                        Container(height: 12.h, color: context.colors.grey100),
                        FractionallySizedBox(
                          widthFactor: value,
                          child: Container(
                            height: 12.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  context.colors.primary300,
                                  context.colors.primary600,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MoneyChip(
                    label: LocaleKeys.raised.tr(),
                    value: formatSar(item.raisedAmount, localeCode: localeCode),
                  ),
                  _MoneyChip(
                    label: LocaleKeys.target.tr(),
                    value: formatSar(item.targetAmount, localeCode: localeCode),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        _SectionTitle(title: LocaleKeys.beneficiaries.tr()),
        SizedBox(height: 8.h),
        for (final b in item.beneficiaries)
          _UserTile(name: b.name, subtitle: b.rankingTier ?? ''),
        SizedBox(height: 16.h),
        _SectionTitle(title: LocaleKeys.contributors.tr()),
        SizedBox(height: 8.h),
        for (final c in item.contributors)
          _UserTile(
            name: c.user.name,
            subtitle:
                '${c.isMandatory ? LocaleKeys.mandatory.tr() : LocaleKeys.optional.tr()} • ${formatSar(c.paidAmount, localeCode: localeCode)}',
          ),
        if (item.visibility == 'open' &&
            item.qrCode != null &&
            item.qrCode!.isNotEmpty) ...[
          SizedBox(height: 16.h),
          QrShareCard(
            qrCode: item.qrCode!,
            title: item.title,
            targetAmount: num.tryParse(item.targetAmount.toString()) ?? 0,
            description: item.description,
          ),
        ],
        SizedBox(height: 24.h),
        Row(
          children: [
            Expanded(
              child: ButtonPrimaryWidget(
                onPressed: () => context.pushRoute(
                  PaymentCreateRoute(contributionId: item.id),
                ),
                label: LocaleKeys.add_payment.tr(),
                prefixIcon: Icon(
                  Icons.payments_outlined,
                  color: context.colors.white,
                  size: 20.h,
                ),
              ),
            ),
            if (item.iAmCreator && item.status == 'active') ...[
              SizedBox(width: 8.w),
              Expanded(
                child: ButtonBorderedWidget(
                  onPressed: () => _confirmClose(context),
                  label: LocaleKeys.close_contribution.tr(),
                  prefixIcon: Icon(
                    Icons.lock_outline_rounded,
                    color: context.colors.primary500,
                    size: 20.h,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Future<void> _confirmClose(BuildContext context) async {
    final confirmed = await ConfirmModal.show(
      context,
      title: LocaleKeys.close_contribution.tr(),
      subTitle: LocaleKeys.close_contribution_confirm.tr(),
    );
    if (confirmed == true) {
      final repo = ref.read(contributionsRepositoryProvider);
      final either = await repo.close(item.id);
      if (!context.mounted) return;
      if (either.isRight) {
        ref.invalidate(contributionDetailProvider(item.id));
      } else {
        OperationInfoModal.showError(
          context,
          subTitle: either.left.errorMsg,
        );
      }
    }
  }
}

class _Skeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsDirectional.all(16.w),
      children: List.generate(
        6,
        (_) => Container(
          margin: EdgeInsetsDirectional.symmetric(vertical: 8.h),
          height: 80.h,
          color: Colors.grey[100],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return TextWidget(
      title,
      style: context.textStyles.displayLgMedium18.copyWith(
        color: context.colors.grey900,
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  const _UserTile({required this.name, required this.subtitle});
  final String name;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.symmetric(vertical: 4),
      padding: EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.md),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: context.colors.primary100,
            radius: 18,
            child: TextWidget(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: context.textStyles.bodyMdMedium14.copyWith(
                color: context.colors.primary700,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(name, style: context.textStyles.bodyMdMedium14),
                if (subtitle.isNotEmpty)
                  TextWidget(
                    subtitle,
                    style: context.textStyles.bodySmRegular12.copyWith(
                      color: context.colors.grey700,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoneyChip extends StatelessWidget {
  const _MoneyChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          label,
          style: context.textStyles.bodySmRegular12.copyWith(
            color: context.colors.grey700,
          ),
        ),
        SizedBox(height: 2.h),
        TextWidget(value, style: context.textStyles.bodyMdMedium14),
      ],
    );
  }
}
