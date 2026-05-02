import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/presentation/providers/contribution_detail_provider.dart';
import 'package:starterkit/src/features/payments/data/di/di.dart';
import 'package:starterkit/src/features/payments/presentation/providers/payments_list_provider.dart';

@RoutePage()
class PaymentCreateScreen extends ConsumerStatefulWidget {
  const PaymentCreateScreen({required this.contributionId, super.key});

  final int contributionId;

  @override
  ConsumerState<PaymentCreateScreen> createState() =>
      _PaymentCreateScreenState();
}

class _PaymentCreateScreenState extends ConsumerState<PaymentCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _note = TextEditingController();
  bool _isAnonymous = false;
  File? _evidence;
  bool _submitting = false;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickEvidence() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _evidence = File(picked.path));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_evidence == null) {
      OperationInfoModal.showError(
        context,
        subTitle: LocaleKeys.evidence_required.tr(),
      );
      return;
    }
    setState(() => _submitting = true);
    final repo = ref.read(paymentsRepositoryProvider);
    final either = await repo.create(
      contributionId: widget.contributionId,
      amount: num.parse(_amount.text),
      isAnonymous: _isAnonymous,
      note: _note.text.trim().isEmpty ? null : _note.text.trim(),
      evidence: _evidence,
    );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (either.isRight) {
      ref
        ..invalidate(contributionDetailProvider(widget.contributionId))
        ..invalidate(paymentsListProvider);
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.payment_submitted.tr(),
        onPressed: () {
          context.popX();
          context.popX();
        },
      );
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.add_payment.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          children: [
            TextFieldWidget(
              controller: _amount,
              labelText: LocaleKeys.amount.tr(),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              prefixIcon: Icon(
                Icons.payments_outlined,
                color: context.colors.grey700,
                size: 20.h,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              validator: (v) {
                final n = num.tryParse(v ?? '');
                return (n == null || n <= 0)
                    ? LocaleKeys.field_required.tr()
                    : null;
              },
            ),
            SizedBox(height: 12.h),
            TextFieldWidget(
              controller: _note,
              labelText: LocaleKeys.note.tr(),
              maxLines: 3,
              minLines: 2,
              prefixIcon: Icon(
                Icons.edit_note_rounded,
                color: context.colors.grey700,
                size: 20.h,
              ),
            ),
            SizedBox(height: 12.h),
            SwitchListTile.adaptive(
              value: _isAnonymous,
              onChanged: (v) => setState(() => _isAnonymous = v),
              title: Text(LocaleKeys.anonymous.tr()),
              secondary: Icon(
                Icons.visibility_off_outlined,
                color: context.colors.grey700,
                size: 20.h,
              ),
            ),
            SizedBox(height: 12.h),
            _EvidencePicker(file: _evidence, onPick: _pickEvidence),
            SizedBox(height: 24.h),
            ButtonPrimaryWidget(
              onPressed: _submitting ? null : _submit,
              label: LocaleKeys.submit.tr(),
              isLoading: _submitting,
              prefixIcon: Icon(
                Icons.upload_rounded,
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

class _EvidencePicker extends StatelessWidget {
  const _EvidencePicker({required this.file, required this.onPick});
  final File? file;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPick,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: Container(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        decoration: BoxDecoration(
          color: context.colors.grey100,
          borderRadius: BorderRadius.all(context.corners.lg),
          border: Border.all(color: context.colors.grey200),
        ),
        child: Row(
          children: [
            Icon(
              file == null ? Icons.attach_file : Icons.check_circle,
              color: file == null
                  ? context.colors.grey700
                  : context.colors.green600,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: TextWidget(
                file == null
                    ? LocaleKeys.attach_evidence.tr()
                    : file!.path.split(Platform.pathSeparator).last,
                style: context.textStyles.bodyMdMedium14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
