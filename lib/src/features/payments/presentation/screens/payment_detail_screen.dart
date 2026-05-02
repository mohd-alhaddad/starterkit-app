import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/payments/data/di/di.dart';
import 'package:starterkit/src/features/payments/data/models/payment_resource.dart';
import 'package:starterkit/src/features/payments/presentation/providers/payments_list_provider.dart';

@RoutePage()
class PaymentDetailScreen extends ConsumerWidget {
  const PaymentDetailScreen({required this.paymentId, super.key});

  final int paymentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPayment = ref.watch(paymentDetailProvider(paymentId));
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.payment_details.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: asyncPayment.when(
        loading: () =>
            const Center(child: CircularProgressIndicator.adaptive()),
        error: (e, _) => CustomErrorWidget(
          errorMessage: e is Failure
              ? e.errorMsg
              : LocaleKeys.something_went_wrong.tr(),
          retryButtonLabel: LocaleKeys.retry.tr(),
          onRetry: () => ref.invalidate(paymentDetailProvider(paymentId)),
        ),
        data: (payment) => _Body(payment: payment, ref: ref),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.payment, required this.ref});
  final PaymentResource payment;
  final WidgetRef ref;

  Color _statusColor(BuildContext context) {
    switch (payment.status) {
      case 'verified':
        return context.colors.green600;
      case 'rejected':
        return context.colors.red600;
      default:
        return context.colors.yellow700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final localeCode = contextLocaleCode();
    return ListView(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      children: [
        Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.all(context.corners.lg),
            border: Border.all(color: context.colors.grey100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                payment.contributionTitle,
                style: context.textStyles.displayLgMedium18,
              ),
              SizedBox(height: 8.h),
              TextWidget(
                formatSar(payment.amount, localeCode: localeCode),
                style: context.textStyles.displayXLgBold20.copyWith(
                  color: context.colors.primary600,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 12.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: _statusColor(context).withAlpha(30),
                  borderRadius: BorderRadius.all(context.corners.full),
                ),
                child: TextWidget(
                  payment.status,
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: _statusColor(context),
                  ),
                ),
              ),
              if (payment.note != null) ...[
                SizedBox(height: 12.h),
                TextWidget(payment.note, style: context.textStyles.bodyMdRegular14),
              ],
            ],
          ),
        ),
        SizedBox(height: 16.h),
        _MetaRow(
          icon: Icons.person_outline_rounded,
          label: LocaleKeys.payer.tr(),
          value: payment.isAnonymous
              ? LocaleKeys.anonymous.tr()
              : (payment.payer?.name ?? '—'),
        ),
        if (payment.acknowledgedBy != null) ...[
          SizedBox(height: 8.h),
          _MetaRow(
            icon: Icons.verified_rounded,
            label: LocaleKeys.acknowledged_by.tr(),
            value: payment.acknowledgedBy?.name ?? '',
            color: context.colors.green600,
          ),
        ],
        if (payment.evidenceUrl != null && payment.evidenceUrl!.isNotEmpty) ...[
          SizedBox(height: 16.h),
          _EvidencePreview(url: payment.evidenceUrl!),
        ],
        SizedBox(height: 16.h),
        if (payment.iCanAcknowledge && payment.status == 'pending')
          Row(
            children: [
              Expanded(
                child: ButtonPrimaryWidget(
                  onPressed: () => _acknowledge(context),
                  label: LocaleKeys.acknowledge.tr(),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: ButtonBorderedWidget(
                  onPressed: () => _reject(context),
                  label: LocaleKeys.reject.tr(),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Future<void> _acknowledge(BuildContext context) async {
    final confirmed = await ConfirmModal.show(
      context,
      title: LocaleKeys.acknowledge.tr(),
      subTitle: LocaleKeys.acknowledge_confirm.tr(),
    );
    if (confirmed != true) return;
    final repo = ref.read(paymentsRepositoryProvider);
    final either = await repo.acknowledge(payment.id);
    if (!context.mounted) return;
    if (either.isRight) {
      ref
        ..invalidate(paymentDetailProvider(payment.id))
        ..invalidate(myAcknowledgmentsProvider);
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.payment_acknowledged.tr(),
      );
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  Future<void> _reject(BuildContext context) async {
    final controller = TextEditingController();
    final reason = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) => Padding(
        padding: EdgeInsetsDirectional.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
          start: 16.w,
          end: 16.w,
          top: 16.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              LocaleKeys.reject_reason.tr(),
              style: context.textStyles.displayLgMedium18,
            ),
            SizedBox(height: 12.h),
            TextFieldWidget(
              controller: controller,
              labelText: LocaleKeys.reason.tr(),
              maxLines: 3,
              minLines: 2,
            ),
            SizedBox(height: 12.h),
            ButtonPrimaryWidget(
              onPressed: () => Navigator.of(sheetCtx).pop(controller.text),
              label: LocaleKeys.submit.tr(),
            ),
          ],
        ),
      ),
    );
    if (reason == null || reason.trim().isEmpty) return;
    final repo = ref.read(paymentsRepositoryProvider);
    final either = await repo.reject(payment.id, reason.trim());
    if (!context.mounted) return;
    if (either.isRight) {
      ref
        ..invalidate(paymentDetailProvider(payment.id))
        ..invalidate(myAcknowledgmentsProvider);
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.payment_rejected.tr(),
      );
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
    this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 12.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Row(
        children: [
          Icon(icon, color: color ?? context.colors.grey700, size: 20.h),
          SizedBox(width: 8.w),
          Expanded(
            child: TextWidget(
              label,
              style: context.textStyles.bodySmRegular12.copyWith(
                color: context.colors.grey700,
              ),
            ),
          ),
          TextWidget(
            value,
            style: context.textStyles.bodyMdMedium14.copyWith(
              color: color ?? context.colors.grey900,
            ),
          ),
        ],
      ),
    );
  }
}

class _EvidencePreview extends StatelessWidget {
  const _EvidencePreview({required this.url});
  final String url;

  bool get _isImage {
    final lower = url.toLowerCase();
    return lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.webp') ||
        lower.endsWith('.gif');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.attach_file_rounded,
              color: context.colors.grey800,
              size: 20.h,
            ),
            SizedBox(width: 8.w),
            TextWidget(
              LocaleKeys.evidence.tr(),
              style: context.textStyles.bodyMdMedium14.copyWith(
                color: context.colors.grey900,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        InkWell(
          onTap: () => _open(context),
          borderRadius: BorderRadius.all(context.corners.lg),
          child: Container(
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.all(context.corners.lg),
              border: Border.all(color: context.colors.grey100),
            ),
            clipBehavior: Clip.antiAlias,
            child: _isImage
                ? Hero(
                    tag: 'evidence-$url',
                    child: ImageNetworkWidget(
                      url,
                      height: 200.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : Padding(
                    padding: EdgeInsetsDirectional.all(16.w),
                    child: Row(
                      children: [
                        Icon(
                          Icons.description_rounded,
                          color: context.colors.primary600,
                          size: 28.h,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextWidget(
                            LocaleKeys.open_attachment.tr(),
                            style: context.textStyles.bodyMdMedium14,
                          ),
                        ),
                        Icon(
                          Icons.open_in_new_rounded,
                          color: context.colors.grey700,
                          size: 18.h,
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Future<void> _open(BuildContext context) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
