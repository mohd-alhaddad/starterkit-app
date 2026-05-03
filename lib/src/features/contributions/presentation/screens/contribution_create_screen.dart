import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';
import 'package:starterkit/src/features/contributions/data/models/create_contribution_request.dart';
import 'package:starterkit/src/features/contributions/presentation/providers/contributions_list_provider.dart';

enum SplitMode { equal, amount, percent }

class _BeneficiaryRow {
  _BeneficiaryRow()
      : identifierController = TextEditingController(),
        nameController = TextEditingController(),
        rowId = DateTime.now().microsecondsSinceEpoch;

  final int rowId;
  final TextEditingController identifierController;
  final TextEditingController nameController;

  void dispose() {
    identifierController.dispose();
    nameController.dispose();
  }
}

class _ContributorRow {
  _ContributorRow()
      : identifierController = TextEditingController(),
        nameController = TextEditingController(),
        valueController = TextEditingController(),
        rowId = DateTime.now().microsecondsSinceEpoch;

  final int rowId;
  final TextEditingController identifierController;
  final TextEditingController nameController;
  final TextEditingController valueController;

  void dispose() {
    identifierController.dispose();
    nameController.dispose();
    valueController.dispose();
  }
}

@RoutePage()
class ContributionCreateScreen extends ConsumerStatefulWidget {
  const ContributionCreateScreen({super.key});

  @override
  ConsumerState<ContributionCreateScreen> createState() =>
      _ContributionCreateScreenState();
}

class _ContributionCreateScreenState
    extends ConsumerState<ContributionCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _amount = TextEditingController();

  String _visibility = 'private';
  bool _requiresConfirmation = true;
  bool _submitting = false;

  SplitMode _splitMode = SplitMode.equal;
  final List<_BeneficiaryRow> _beneficiaries = [_BeneficiaryRow()];
  final List<_ContributorRow> _contributors = [_ContributorRow()];

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _amount.dispose();
    for (final row in _beneficiaries) {
      row.dispose();
    }
    for (final row in _contributors) {
      row.dispose();
    }
    super.dispose();
  }

  num get _targetAmount => num.tryParse(_amount.text) ?? 0;

  /// Computed target_amount per contributor in SAR, depending on split mode.
  num? _targetForRow(int index) {
    final target = _targetAmount;
    if (target <= 0) return null;
    switch (_splitMode) {
      case SplitMode.equal:
        if (_contributors.isEmpty) return null;
        return target / _contributors.length;
      case SplitMode.amount:
        final entered = num.tryParse(_contributors[index].valueController.text);
        return entered;
      case SplitMode.percent:
        final entered = num.tryParse(_contributors[index].valueController.text);
        if (entered == null) return null;
        return target * entered / 100;
    }
  }

  num get _splitTotal {
    num total = 0;
    for (var i = 0; i < _contributors.length; i++) {
      total += _targetForRow(i) ?? 0;
    }
    return total;
  }

  String? _nullIfEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = _targetAmount;

    final beneficiaryPayload = <BeneficiaryInput>[];
    for (final row in _beneficiaries) {
      final identifier = row.identifierController.text.trim();
      if (identifier.isEmpty) continue;
      beneficiaryPayload.add(BeneficiaryInput(
        identifier: identifier,
        name: _nullIfEmpty(row.nameController.text),
      ));
    }
    if (beneficiaryPayload.isEmpty) {
      OperationInfoModal.showError(
        context,
        subTitle: LocaleKeys.beneficiary_required.tr(),
      );
      return;
    }

    final contributorPayload = <ContributorInput>[];
    for (var i = 0; i < _contributors.length; i++) {
      final row = _contributors[i];
      final identifier = row.identifierController.text.trim();
      if (identifier.isEmpty) continue;
      final amt = _targetForRow(i);
      contributorPayload.add(ContributorInput(
        identifier: identifier,
        name: _nullIfEmpty(row.nameController.text),
        isMandatory: false,
        targetAmount: amt,
      ));
    }

    if (contributorPayload.isEmpty) {
      OperationInfoModal.showError(
        context,
        subTitle: LocaleKeys.at_least_one_contributor.tr(),
      );
      return;
    }

    setState(() => _submitting = true);
    final repo = ref.read(contributionsRepositoryProvider);
    final either = await repo.create(
      CreateContributionRequest(
        title: _title.text.trim(),
        description: _description.text.trim().isEmpty
            ? null
            : _description.text.trim(),
        visibility: _visibility,
        targetAmount: amount,
        beneficiaries: beneficiaryPayload,
        requiresConfirmation: _requiresConfirmation,
        contributors: contributorPayload,
      ),
    );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (either.isRight) {
      ref.invalidate(contributionsListProvider);
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.created_successfully.tr(),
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
        title: Text(LocaleKeys.new_contribution.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
            children: [
              TextFieldWidget(
                controller: _title,
                labelText: LocaleKeys.title.tr(),
                prefixIcon: Icon(
                  Icons.bookmark_outline_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
                validator: (v) => (v ?? '').trim().length < 3
                    ? LocaleKeys.field_required.tr()
                    : null,
              ),
              SizedBox(height: 12.h),
              TextFieldWidget(
                controller: _description,
                labelText: LocaleKeys.description.tr(),
                maxLines: 3,
                minLines: 2,
                prefixIcon: Icon(
                  Icons.notes_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
              ),
              SizedBox(height: 12.h),
              TextFieldWidget(
                controller: _amount,
                labelText: LocaleKeys.target_amount.tr(),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                prefixIcon: Icon(
                  Icons.payments_outlined,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  final n = num.tryParse(v ?? '');
                  return (n == null || n <= 0)
                      ? LocaleKeys.field_required.tr()
                      : null;
                },
              ),
              SizedBox(height: 16.h),
              _BeneficiariesSection(
                beneficiaries: _beneficiaries,
                onAdd: () => setState(
                  () => _beneficiaries.add(_BeneficiaryRow()),
                ),
                onRemove: (i) => setState(() {
                  _beneficiaries[i].dispose();
                  _beneficiaries.removeAt(i);
                }),
              ),
              SizedBox(height: 16.h),
              _VisibilityRow(
                value: _visibility,
                onChanged: (v) => setState(() => _visibility = v),
              ),
              SwitchListTile.adaptive(
                value: _requiresConfirmation,
                onChanged: (v) => setState(() => _requiresConfirmation = v),
                title: Text(LocaleKeys.requires_confirmation.tr()),
                secondary: Icon(
                  Icons.verified_user_outlined,
                  color: context.colors.grey700,
                  size: 22.h,
                ),
              ),
              SizedBox(height: 16.h),
              _AdvancedSection(
                child: _ContributorsSection(
                  contributors: _contributors,
                  splitMode: _splitMode,
                  target: _targetAmount,
                  splitTotal: _splitTotal,
                  computedFor: _targetForRow,
                  onChangeMode: (m) => setState(() => _splitMode = m),
                  onAdd: () => setState(
                    () => _contributors.add(_ContributorRow()),
                  ),
                  onRemove: (i) => setState(() {
                    _contributors[i].dispose();
                    _contributors.removeAt(i);
                  }),
                  onValueChanged: () => setState(() {}),
                ),
              ),
              SizedBox(height: 16.h),
              ButtonPrimaryWidget(
                onPressed: _submitting ? null : _submit,
                label: LocaleKeys.create.tr(),
                isLoading: _submitting,
                prefixIcon: Icon(
                  Icons.add_circle_outline_rounded,
                  color: context.colors.white,
                  size: 20.h,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BeneficiariesSection extends StatelessWidget {
  const _BeneficiariesSection({
    required this.beneficiaries,
    required this.onAdd,
    required this.onRemove,
  });

  final List<_BeneficiaryRow> beneficiaries;
  final VoidCallback onAdd;
  final void Function(int) onRemove;

  @override
  Widget build(BuildContext context) {
    final canRemove = beneficiaries.length > 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.people_outline_rounded,
              color: context.colors.grey800,
              size: 20.h,
            ),
            SizedBox(width: 8.w),
            TextWidget(
              LocaleKeys.beneficiaries.tr(),
              style: context.textStyles.displayLgMedium18.copyWith(
                color: context.colors.grey900,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        ...List.generate(beneficiaries.length, (i) {
          return Padding(
            padding: EdgeInsetsDirectional.only(bottom: 8.h),
            child: _BeneficiaryTile(
              row: beneficiaries[i],
              canRemove: canRemove,
              onRemove: () => onRemove(i),
            ),
          );
        }),
        SizedBox(height: 4.h),
        OutlinedButton.icon(
          onPressed: onAdd,
          icon: Icon(Icons.person_add_alt_1_rounded, size: 18.h),
          label: Text(LocaleKeys.add_beneficiary.tr()),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: 12.h,
              horizontal: 16.w,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(context.corners.full),
            ),
          ),
        ),
      ],
    );
  }
}

class _BeneficiaryTile extends StatelessWidget {
  const _BeneficiaryTile({
    required this.row,
    required this.canRemove,
    required this.onRemove,
  });

  final _BeneficiaryRow row;
  final bool canRemove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextFieldWidget(
                  controller: row.identifierController,
                  labelText: LocaleKeys.email_or_phone.tr(),
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icon(
                    Icons.alternate_email_rounded,
                    color: context.colors.grey700,
                    size: 20.h,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              IconButton(
                tooltip: LocaleKeys.remove.tr(),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: canRemove
                      ? context.colors.red600
                      : context.colors.grey400,
                  size: 22.h,
                ),
                onPressed: canRemove ? onRemove : null,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          TextFieldWidget(
            controller: row.nameController,
            labelText: LocaleKeys.optional_name.tr(),
            prefixIcon: Icon(
              Icons.person_outline_rounded,
              color: context.colors.grey700,
              size: 20.h,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContributorsSection extends StatelessWidget {
  const _ContributorsSection({
    required this.contributors,
    required this.splitMode,
    required this.target,
    required this.splitTotal,
    required this.computedFor,
    required this.onChangeMode,
    required this.onAdd,
    required this.onRemove,
    required this.onValueChanged,
  });

  final List<_ContributorRow> contributors;
  final SplitMode splitMode;
  final num target;
  final num splitTotal;
  final num? Function(int index) computedFor;
  final void Function(SplitMode) onChangeMode;
  final VoidCallback onAdd;
  final void Function(int) onRemove;
  final VoidCallback onValueChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.handshake_outlined,
              color: context.colors.grey800,
              size: 20.h,
            ),
            SizedBox(width: 8.w),
            TextWidget(
              LocaleKeys.contributors.tr(),
              style: context.textStyles.displayLgMedium18.copyWith(
                color: context.colors.grey900,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        _SplitModePicker(value: splitMode, onChanged: onChangeMode),
        SizedBox(height: 12.h),
        ...List.generate(contributors.length, (i) {
          return Padding(
            padding: EdgeInsetsDirectional.only(bottom: 8.h),
            child: _ContributorTile(
              row: contributors[i],
              splitMode: splitMode,
              computedAmount: computedFor(i),
              onRemove: () => onRemove(i),
              onValueChanged: onValueChanged,
            ),
          );
        }),
        OutlinedButton.icon(
          onPressed: onAdd,
          icon: Icon(Icons.person_add_alt_1_rounded, size: 18.h),
          label: Text(LocaleKeys.add_contributor.tr()),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: 12.h,
              horizontal: 16.w,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(context.corners.full),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        _SplitSummary(target: target, total: splitTotal),
      ],
    );
  }
}

class _SplitModePicker extends StatelessWidget {
  const _SplitModePicker({required this.value, required this.onChanged});
  final SplitMode value;
  final void Function(SplitMode) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(4.w),
      decoration: BoxDecoration(
        color: context.colors.grey100,
        borderRadius: BorderRadius.all(context.corners.full),
      ),
      child: Row(
        children: [
          _modeChip(context, SplitMode.equal, LocaleKeys.split_equal.tr(),
              Icons.balance),
          _modeChip(context, SplitMode.amount, LocaleKeys.split_amount.tr(),
              Icons.payments_outlined),
          _modeChip(context, SplitMode.percent, LocaleKeys.split_percent.tr(),
              Icons.percent),
        ],
      ),
    );
  }

  Widget _modeChip(
    BuildContext context,
    SplitMode mode,
    String label,
    IconData icon,
  ) {
    final selected = mode == value;
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(mode),
        borderRadius: BorderRadius.all(context.corners.full),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: EdgeInsetsDirectional.symmetric(vertical: 10.h),
          alignment: AlignmentDirectional.center,
          decoration: BoxDecoration(
            color: selected ? context.colors.white : Colors.transparent,
            borderRadius: BorderRadius.all(context.corners.full),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16.h,
                color: selected
                    ? context.colors.primary500
                    : context.colors.grey700,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: TextWidget(
                  label,
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: selected
                        ? context.colors.primary600
                        : context.colors.grey700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContributorTile extends StatelessWidget {
  const _ContributorTile({
    required this.row,
    required this.splitMode,
    required this.computedAmount,
    required this.onRemove,
    required this.onValueChanged,
  });

  final _ContributorRow row;
  final SplitMode splitMode;
  final num? computedAmount;
  final VoidCallback onRemove;
  final VoidCallback onValueChanged;

  @override
  Widget build(BuildContext context) {
    final readOnlyValue = splitMode == SplitMode.equal;
    final valueLabel = splitMode == SplitMode.percent
        ? LocaleKeys.percent.tr()
        : LocaleKeys.amount_sar.tr();

    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextFieldWidget(
                  controller: row.identifierController,
                  labelText: LocaleKeys.email_or_phone.tr(),
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icon(
                    Icons.alternate_email_rounded,
                    color: context.colors.grey700,
                    size: 20.h,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              IconButton(
                tooltip: LocaleKeys.remove.tr(),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: context.colors.red600,
                  size: 22.h,
                ),
                onPressed: onRemove,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          TextFieldWidget(
            controller: row.nameController,
            labelText: LocaleKeys.optional_name.tr(),
            keyboardType: TextInputType.name,
            prefixIcon: Icon(
              Icons.person_outline_rounded,
              color: context.colors.grey700,
              size: 20.h,
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(top: 4.h, start: 4.w),
            child: TextWidget(
              LocaleKeys.optional_name_hint.tr(),
              style: context.textStyles.bodySmRegular12.copyWith(
                color: context.colors.grey700,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          readOnlyValue
              ? _ReadOnlyAmount(amount: computedAmount)
              : TextFieldWidget(
                  controller: row.valueController,
                  labelText: valueLabel,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  prefixIcon: Icon(
                    splitMode == SplitMode.percent
                        ? Icons.percent
                        : Icons.payments_outlined,
                    color: context.colors.grey700,
                    size: 20.h,
                  ),
                  onChanged: (_) => onValueChanged(),
                ),
          if (splitMode == SplitMode.percent && computedAmount != null)
            Padding(
              padding: EdgeInsetsDirectional.only(top: 6.h),
              child: TextWidget(
                '≈ ${formatSar(computedAmount, localeCode: contextLocaleCode())}',
                style: context.textStyles.bodySmRegular12.copyWith(
                  color: context.colors.grey700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ReadOnlyAmount extends StatelessWidget {
  const _ReadOnlyAmount({required this.amount});
  final num? amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.w,
        vertical: 14.h,
      ),
      decoration: BoxDecoration(
        color: context.colors.grey50,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Row(
        children: [
          Icon(
            Icons.balance,
            color: context.colors.grey700,
            size: 18.h,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextWidget(
              amount == null
                  ? '—'
                  : formatSar(amount, localeCode: contextLocaleCode()),
              style: context.textStyles.bodyMdMedium14.copyWith(
                color: context.colors.grey800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SplitSummary extends StatelessWidget {
  const _SplitSummary({required this.target, required this.total});
  final num target;
  final num total;

  @override
  Widget build(BuildContext context) {
    final diff = total - target;
    final balanced = diff.abs() < 0.01;
    final localeCode = contextLocaleCode();

    Color statusColor;
    IconData statusIcon;
    String statusText;
    if (balanced) {
      statusColor = context.colors.green600;
      statusIcon = Icons.check_circle_rounded;
      statusText = LocaleKeys.split_balanced.tr();
    } else if (diff > 0) {
      statusColor = context.colors.red600;
      statusIcon = Icons.error_outline_rounded;
      statusText = LocaleKeys.split_overflow.tr(
        namedArgs: {'value': diff.toStringAsFixed(2)},
      );
    } else {
      statusColor = context.colors.yellow700;
      statusIcon = Icons.info_outline_rounded;
      statusText = LocaleKeys.split_underflow.tr(
        namedArgs: {'value': (-diff).toStringAsFixed(2)},
      );
    }

    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 22.h),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  '${LocaleKeys.split_total.tr()}: ${formatSar(total, localeCode: localeCode)}',
                  style: context.textStyles.bodyMdMedium14.copyWith(
                    color: statusColor,
                  ),
                ),
                SizedBox(height: 2.h),
                TextWidget(
                  statusText,
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: statusColor,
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

class _AdvancedSection extends StatefulWidget {
  const _AdvancedSection({required this.child});
  final Widget child;

  @override
  State<_AdvancedSection> createState() => _AdvancedSectionState();
}

class _AdvancedSectionState extends State<_AdvancedSection>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.all(context.corners.lg),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.tune_rounded,
                    color: context.colors.grey800,
                    size: 20.h,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: TextWidget(
                      LocaleKeys.advanced.tr(),
                      style: context.textStyles.bodyMdMedium14.copyWith(
                        color: context.colors.grey900,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 220),
                    turns: _expanded ? 0.5 : 0,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: context.colors.grey700,
                      size: 24.h,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: ClipRect(
              child: Align(
                alignment: AlignmentDirectional.topStart,
                heightFactor: _expanded ? 1.0 : 0.0,
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    16.w,
                    0,
                    16.w,
                    16.h,
                  ),
                  child: widget.child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VisibilityRow extends StatelessWidget {
  const _VisibilityRow({required this.value, required this.onChanged});
  final String value;
  final void Function(String) onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _Pill(
            label: LocaleKeys.filter_private.tr(),
            selected: value == 'private',
            icon: Icons.lock_outline_rounded,
            onTap: () => onChanged('private'),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: _Pill(
            label: LocaleKeys.filter_open.tr(),
            selected: value == 'open',
            icon: Icons.public_rounded,
            onTap: () => onChanged('open'),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.selected,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.all(context.corners.full),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
        alignment: AlignmentDirectional.center,
        decoration: BoxDecoration(
          color: selected ? context.colors.primary500 : context.colors.grey100,
          borderRadius: BorderRadius.all(context.corners.full),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18.h,
              color: selected ? Colors.white : context.colors.grey800,
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: TextWidget(
                label,
                style: context.textStyles.bodyMdMedium14.copyWith(
                  color: selected ? Colors.white : context.colors.grey800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
