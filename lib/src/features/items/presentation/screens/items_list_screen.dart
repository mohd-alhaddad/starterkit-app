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

/// Paginated list of items — the canonical example of consuming the API's
/// paginator via PaginatedListView. Copy this screen as the template for new
/// resource lists.
@RoutePage()
class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  // Bump this key to force PaginatedListView to rebuild and re-fetch — used
  // after returning from create/edit/delete so the list reflects the change.
  int _reloadKey = 0;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(itemsRepositoryProvider);
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.items.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              context.spaces.spacing400,
              context.spaces.spacing300,
              context.spaces.spacing400,
              context.spaces.spacing200,
            ),
            child: PaginatedListSearchField(
              hintText: LocaleKeys.search.tr(),
              onChanged: (q) => setState(() => _query = q),
            ),
          ),
          Expanded(
            child: PaginatedListView<Item>(
              key: ValueKey(_reloadKey),
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: context.spaces.spacing400,
                vertical: context.spaces.spacing200,
              ),
              searchQuery: _query.isEmpty ? null : _query,
              fetcher: (page, q) => repo.list(page: page, q: q),
              emptyMessage: LocaleKeys.no_items_yet.tr(),
              itemBuilder: (context, item) => _ItemTile(
                item: item,
                onTap: () async {
                  final changed = await context.pushRoute(
                    ItemDetailRoute(itemId: item.id),
                  );
                  if (changed == true && mounted) {
                    setState(() => _reloadKey++);
                  }
                },
              ),
            ),
          ),
        ],
      ),
      footer: IfCan(
        'item.create',
        child: Padding(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          child: ButtonPrimaryWidget(
            onPressed: () async {
              final created = await context.pushRoute(
                const ItemFormRoute(itemId: null),
              );
              if (created == true && mounted) {
                setState(() => _reloadKey++);
              }
            },
            label: LocaleKeys.new_item.tr(),
            prefixIcon: Icon(Icons.add_rounded,
                color: context.colors.white, size: 20.h),
          ),
        ),
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.item, required this.onTap});

  final Item item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isActive = item.isActive ?? true;
    return Material(
      color: context.colors.white,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(context.corners.lg),
        child: Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(context.corners.lg),
            border: Border.all(color: context.colors.grey100),
          ),
          child: Row(
            children: [
              Container(
                width: 8.r,
                height: 8.r,
                decoration: BoxDecoration(
                  color:
                      isActive ? context.colors.green600 : context.colors.grey400,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      item.name,
                      style: context.textStyles.bodyMdMedium14.copyWith(
                        color: context.colors.grey900,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if ((item.description ?? '').isNotEmpty) ...[
                      SizedBox(height: 2.h),
                      TextWidget(
                        item.description,
                        style: context.textStyles.bodySmRegular12.copyWith(
                          color: context.colors.grey700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: context.colors.grey500,
                size: 22.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
