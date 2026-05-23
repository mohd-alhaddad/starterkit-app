import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/utils/time_ago.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/notifications/data/models/notification_resource.dart';
import 'package:starterkit_mobile/src/features/notifications/presentation/providers/notifications_providers.dart';

@RoutePage()
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncList = ref.watch(notificationsListProvider);
    final asyncUnread = ref.watch(unreadCountProvider);
    final unread = asyncUnread.maybeWhen(data: (v) => v, orElse: () => 0);

    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.notifications.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: unread > 0 ? () => _markAllRead(context, ref) : null,
            child: Text(LocaleKeys.mark_all_read.tr()),
          ),
        ],
      ),
      child: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(notificationsListProvider)
            ..invalidate(unreadCountProvider);
          await ref.read(notificationsListProvider.future);
        },
        child: asyncList.when(
          loading: () => Skeletonizer(
            child: ListView.separated(
              padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
              itemCount: 5,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (_, __) => Container(
                height: 80.h,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.all(context.corners.lg),
                ),
              ),
            ),
          ),
          error: (e, _) => _ErrorState(
            message: e.toString(),
            onRetry: () => ref.invalidate(notificationsListProvider),
          ),
          data: (page) {
            if (page.items.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 120.h),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.notifications_none_rounded,
                          size: 64.r,
                          color: context.colors.grey400,
                        ),
                        SizedBox(height: 12.h),
                        TextWidget(
                          LocaleKeys.no_notifications.tr(),
                          style: context.textStyles.bodyMdRegular14.copyWith(
                            color: context.colors.grey700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
              itemCount: page.items.length,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (context, index) {
                final item = page.items[index];
                return _NotificationTile(
                  notification: item,
                  onTap: () => _onTap(context, ref, item),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _markAllRead(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(notificationsRepositoryProvider);
    final either = await repo.markAllRead();
    if (!context.mounted) return;
    if (either.isRight) {
      ref
        ..invalidate(notificationsListProvider)
        ..invalidate(unreadCountProvider);
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  Future<void> _onTap(
    BuildContext context,
    WidgetRef ref,
    NotificationResource item,
  ) async {
    if (item.isUnread) {
      final repo = ref.read(notificationsRepositoryProvider);
      // Fire and forget mark-read; refresh providers afterwards.
      unawaited(
        repo.markRead(item.id).then((_) {
          ref
            ..invalidate(notificationsListProvider)
            ..invalidate(unreadCountProvider);
        }),
      );
    }
    // No-op tap by default — projects can route by `item.type` here, e.g.:
    //   if (item.type.startsWith('order.')) pushRoute(OrderDetailRoute(...));
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.notification, required this.onTap});

  final NotificationResource notification;
  final VoidCallback onTap;

  /// Generic notification rendering — the starter kit assumes the API sends
  /// `payload.title` and `payload.body` strings. If a project wants
  /// type-specific icons/colors, switch on `notification.type` here.
  Color _iconColor(BuildContext context) {
    if (notification.type.endsWith('.error') ||
        notification.type.endsWith('.rejected')) {
      return context.colors.red600;
    }
    if (notification.type.endsWith('.success') ||
        notification.type.endsWith('.verified')) {
      return context.colors.green600;
    }
    return context.colors.primary600;
  }

  IconData _icon() {
    if (notification.type.endsWith('.error') ||
        notification.type.endsWith('.rejected')) {
      return Icons.error_outline_rounded;
    }
    if (notification.type.endsWith('.success') ||
        notification.type.endsWith('.verified')) {
      return Icons.check_circle_outline_rounded;
    }
    return Icons.notifications_rounded;
  }

  String _titleText() =>
      notification.payload['title']?.toString() ??
      notification.type;

  String _subtitleText() =>
      notification.payload['body']?.toString() ??
      notification.payload['message']?.toString() ??
      '';

  String _formatTimestamp() => humanizeRelative(notification.createdAt);

  @override
  Widget build(BuildContext context) {
    final iconColor = _iconColor(context);
    final title = _titleText();
    return Material(
      color: notification.isUnread
          ? context.colors.primary50
          : context.colors.white,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(context.corners.lg),
        child: Padding(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: iconColor.withAlpha(25),
                  shape: BoxShape.circle,
                ),
                alignment: AlignmentDirectional.center,
                child: Icon(_icon(), size: 20.r, color: iconColor),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      title,
                      style: context.textStyles.bodyMdMedium14.copyWith(
                        color: context.colors.grey900,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    TextWidget(
                      _subtitleText(),
                      style: context.textStyles.bodySmRegular12.copyWith(
                        color: context.colors.grey700,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              TextWidget(
                _formatTimestamp(),
                style: context.textStyles.bodySmRegular12.copyWith(
                  color: context.colors.grey600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              message,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.red600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(LocaleKeys.retry.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
