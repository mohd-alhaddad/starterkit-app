import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/items/data/di/di.dart';
import 'package:starterkit_mobile/src/features/items/data/models/item.dart';

@RoutePage()
class ItemDetailScreen extends ConsumerStatefulWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final int itemId;

  @override
  ConsumerState<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends ConsumerState<ItemDetailScreen> {
  Item? _item;
  bool _loading = true;
  String? _error;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final repo = ref.read(itemsRepositoryProvider);
    final either = await repo.show(widget.itemId);
    if (!mounted) return;
    if (either.isRight) {
      setState(() {
        _item = either.right;
        _loading = false;
      });
    } else {
      setState(() {
        _error = either.left.errorMsg;
        _loading = false;
      });
    }
  }

  Future<void> _delete() async {
    final confirmed = await ConfirmModal.show(
      context,
      title: LocaleKeys.delete.tr(),
      subTitle: LocaleKeys.confirm_delete_item.tr(),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _deleting = true);
    final either = await ref
        .read(itemsRepositoryProvider)
        .destroy(widget.itemId);
    if (!mounted) return;
    setState(() => _deleting = false);
    if (either.isRight) {
      showSuccessSnack(context, either.right);
      context.popX(true);
    } else {
      showErrorSnack(context, either.left.errorMsg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.item_details.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (_item != null)
            IfCan(
              'item.update',
              child: IconButton(
                tooltip: LocaleKeys.edit.tr(),
                icon: const Icon(Icons.edit_outlined),
                onPressed: () async {
                  final changed = await context.pushRoute(
                    ItemFormRoute(itemId: _item!.id),
                  );
                  if (changed == true && mounted) _load();
                },
              ),
            ),
        ],
      ),
      child: _loading
          ? const DetailSkeleton()
          : (_error != null
              ? CustomErrorWidget(
                  errorMessage: _error!,
                  onRetry: _load,
                  retryButtonLabel: LocaleKeys.retry.tr(),
                )
              : _Content(item: _item!, deleting: _deleting, onDelete: _delete)),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.item,
    required this.deleting,
    required this.onDelete,
  });

  final Item item;
  final bool deleting;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isActive = item.isActive ?? true;
    return ListView(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      children: [
        TextWidget(
          item.name,
          style: context.textStyles.displayXLgBold20.copyWith(
            color: context.colors.grey900,
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          children: [
            Container(
              width: 8.r,
              height: 8.r,
              decoration: BoxDecoration(
                color: isActive
                    ? context.colors.green600
                    : context.colors.grey400,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 6.w),
            TextWidget(
              isActive ? LocaleKeys.active.tr() : LocaleKeys.inactive.tr(),
              style: context.textStyles.bodySmRegular12.copyWith(
                color: context.colors.grey700,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        if ((item.description ?? '').isNotEmpty)
          Container(
            padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.all(context.corners.lg),
              border: Border.all(color: context.colors.grey100),
            ),
            child: TextWidget(
              item.description,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.grey800,
              ),
            ),
          ),
        SizedBox(height: 16.h),
        if (item.slug != null) _Row(label: 'slug', value: item.slug!),
        if (item.createdAt != null)
          _Row(label: LocaleKeys.created_at.tr(), value: item.createdAt!),
        if (item.updatedAt != null)
          _Row(label: LocaleKeys.updated_at.tr(), value: item.updatedAt!),
        SizedBox(height: 24.h),
        // Hide the destructive action for read-only roles — the API still
        // enforces this, but no point showing a button that 403s.
        IfCan(
          'item.delete',
          child: ButtonBorderedWidget(
            onPressed: deleting ? null : onDelete,
            isLoading: deleting,
            label: LocaleKeys.delete.tr(),
            prefixIcon: Icon(
              Icons.delete_outline_rounded,
              color: context.colors.red600,
              size: 20.h,
            ),
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            label,
            style: context.textStyles.bodySmRegular12.copyWith(
              color: context.colors.grey700,
            ),
          ),
          Flexible(
            child: TextWidget(
              value,
              style: context.textStyles.bodySmRegular12.copyWith(
                color: context.colors.grey900,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
