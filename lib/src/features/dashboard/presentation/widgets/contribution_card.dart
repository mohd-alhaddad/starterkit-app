import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_summary.dart';

class ContributionCard extends StatelessWidget {
  const ContributionCard({
    required this.item,
    required this.onTap,
    this.heroPrefix = 'contrib',
    super.key,
  });

  final ContributionSummary item;
  final VoidCallback onTap;
  final String heroPrefix;

  @override
  Widget build(BuildContext context) {
    final percent = item.progressPercent.clamp(0, 100);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(context.corners.lg),
        child: Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.all(context.corners.lg),
            boxShadow: [
              BoxShadow(
                color: context.colors.grey200.withAlpha(80),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Hero(
                      tag: '$heroPrefix-title-${item.id}',
                      flightShuttleBuilder: (_, __, ___, ____, _____) =>
                          Material(color: Colors.transparent, child: _title(context)),
                      child: _title(context),
                    ),
                  ),
                  _StatusChip(status: item.status, visibility: item.visibility),
                ],
              ),
              SizedBox(height: 12.h),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: percent / 100),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return ClipRRect(
                    borderRadius: BorderRadius.all(context.corners.full),
                    child: Stack(
                      children: [
                        Container(height: 8.h, color: context.colors.grey100),
                        FractionallySizedBox(
                          widthFactor: value,
                          child: Container(
                            height: 8.h,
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
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    formatSar(item.raisedAmount, localeCode: contextLocaleCode()),
                    style: context.textStyles.bodyMdMedium14.copyWith(
                      color: context.colors.primary700,
                    ),
                  ),
                  TextWidget(
                    '$percent%',
                    style: context.textStyles.bodySmRegular12.copyWith(
                      color: context.colors.grey700,
                    ),
                  ),
                  TextWidget(
                    formatSar(item.targetAmount, localeCode: contextLocaleCode()),
                    style: context.textStyles.bodySmRegular12.copyWith(
                      color: context.colors.grey700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _title(BuildContext context) => TextWidget(
    item.title,
    style: context.textStyles.displayLgMedium18.copyWith(
      color: context.colors.grey900,
    ),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
  );
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status, required this.visibility});

  final String status;
  final String visibility;

  @override
  Widget build(BuildContext context) {
    final isClosed = status == 'closed';
    final isOpen = visibility == 'open';
    final color = isClosed
        ? context.colors.grey500
        : (isOpen ? context.colors.primary500 : context.colors.yellow600);
    final label = isClosed
        ? LocaleKeys.status_closed.tr()
        : (isOpen ? LocaleKeys.filter_open.tr() : LocaleKeys.filter_private.tr());
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: context.spaces.spacing200,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(40),
        borderRadius: BorderRadius.all(context.corners.full),
      ),
      child: TextWidget(
        label,
        style: context.textStyles.bodySmRegular12.copyWith(color: color),
      ),
    );
  }
}
