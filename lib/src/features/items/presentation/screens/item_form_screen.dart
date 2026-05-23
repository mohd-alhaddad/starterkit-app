import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/models/form_errors.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/items/data/di/di.dart';
import 'package:starterkit_mobile/src/features/items/domain/entities/item_requests.dart';

/// Create OR edit. Pass `itemId: null` for create, a real id to edit.
///
/// Canonical example of the FormErrors pattern: every failed save stuffs the
/// resulting `Failure` into `_errors`, [ApiErrorBanner] renders the top-level
/// message at the top, and a [FieldErrorText] sits under each input keyed by
/// the validation rule name (`name`, `description`, `is_active`).
@RoutePage()
class ItemFormScreen extends ConsumerStatefulWidget {
  const ItemFormScreen({super.key, this.itemId});

  /// Null = create, otherwise = edit.
  final int? itemId;

  @override
  ConsumerState<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends ConsumerState<ItemFormScreen> {
  final _name = TextEditingController();
  final _description = TextEditingController();
  bool _isActive = true;

  bool _loading = false;
  bool _saving = false;
  FormErrors _errors = FormErrors.empty;

  bool get _isEdit => widget.itemId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) _load();
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final either =
        await ref.read(itemsRepositoryProvider).show(widget.itemId!);
    if (!mounted) return;
    if (either.isRight) {
      final item = either.right;
      _name.text = item.name;
      _description.text = item.description ?? '';
      _isActive = item.isActive ?? true;
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _errors = FormErrors.empty;
    });
    final body = ItemUpsertRequest(
      name: _name.text.trim(),
      description:
          _description.text.trim().isEmpty ? null : _description.text.trim(),
      isActive: _isActive,
    );
    final repo = ref.read(itemsRepositoryProvider);
    final either = _isEdit
        ? await repo.update(widget.itemId!, body)
        : await repo.create(body);
    if (!mounted) return;
    setState(() => _saving = false);
    if (either.isRight) {
      // Snack > full-screen modal for routine save confirmations — the user
      // moved on; don't make them tap "OK" before the list refreshes.
      showSuccessSnack(context, LocaleKeys.item_saved.tr());
      context.popX(true);
    } else {
      // Stay on the form — the banner + per-field text below will surface
      // the message and per-field rule violations inline.
      setState(() => _errors = FormErrors.fromFailure(either.left));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(_isEdit
            ? LocaleKeys.edit_item.tr()
            : LocaleKeys.new_item.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: _loading
          ? const DetailSkeleton()
          : SingleChildScrollView(
              padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ApiErrorBanner(errors: _errors),
                  TextFieldWidget(
                    controller: _name,
                    labelText: LocaleKeys.name.tr(),
                  ),
                  FieldErrorText(name: 'name', errors: _errors),
                  SizedBox(height: 12.h),
                  TextFieldWidget(
                    controller: _description,
                    labelText: LocaleKeys.description.tr(),
                    maxLines: 4,
                    minLines: 3,
                  ),
                  FieldErrorText(name: 'description', errors: _errors),
                  SizedBox(height: 12.h),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(LocaleKeys.active.tr()),
                    value: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                  FieldErrorText(name: 'is_active', errors: _errors),
                  SizedBox(height: 24.h),
                  ButtonPrimaryWidget(
                    onPressed: _saving ? null : _save,
                    isLoading: _saving,
                    label: LocaleKeys.save.tr(),
                  ),
                ],
              ),
            ),
    );
  }
}
