import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

class RankingBadge extends StatefulWidget {
  const RankingBadge({
    required this.tier,
    this.size = 84,
    this.pulse = true,
    this.showLabel = true,
    super.key,
  });

  final String? tier;
  final double size;
  final bool pulse;
  final bool showLabel;

  @override
  State<RankingBadge> createState() => _RankingBadgeState();
}

class _RankingBadgeState extends State<RankingBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  void initState() {
    super.initState();
    if (widget.pulse) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _tierColor(BuildContext context) {
    switch (widget.tier) {
      case 'gold':
        return const Color(0xFFFFD700);
      case 'silver':
        return const Color(0xFFC0C0C0);
      case 'bronze':
        return const Color(0xFFCD7F32);
      default:
        return context.colors.grey300;
    }
  }

  String _tierLabel(BuildContext context) {
    switch (widget.tier) {
      case 'gold':
        return LocaleKeys.tier_gold.tr();
      case 'silver':
        return LocaleKeys.tier_silver.tr();
      case 'bronze':
        return LocaleKeys.tier_bronze.tr();
      default:
        return LocaleKeys.tier_none.tr();
    }
  }

  AssetGenImage? _tierImage() {
    switch (widget.tier) {
      case 'gold':
        return Assets.images.rankingGoldBadge;
      case 'silver':
        return Assets.images.rankingSilverBadge;
      case 'bronze':
        return Assets.images.rankingBronzeBadge;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _tierColor(context);
    final image = _tierImage();
    final label = _tierLabel(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = widget.pulse ? _controller.value : 0.0;
            final scale = 1 + (t * 0.08);
            final ringSize = widget.size * (1 + t * 0.35);
            final ringAlpha = ((1 - t) * 110).round();
            return SizedBox(
              width: widget.size * 1.4,
              height: widget.size * 1.4,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (widget.pulse)
                    Container(
                      width: ringSize,
                      height: ringSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: color.withAlpha(ringAlpha),
                          width: 2,
                        ),
                      ),
                    ),
                  Transform.scale(
                    scale: scale,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: color.withAlpha(120),
                            blurRadius: 28,
                            spreadRadius: 2 + t * 4,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: image != null
                            ? image.image(
                                width: widget.size,
                                height: widget.size,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      color.withAlpha(255),
                                      color.withAlpha(140),
                                    ],
                                    radius: 0.85,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.workspace_premium_outlined,
                                  color: Colors.white,
                                  size: widget.size * 0.45,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        if (widget.showLabel) ...[
          SizedBox(height: 8.h),
          TextWidget(
            label,
            style: context.textStyles.bodyMdMedium16.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
    );
  }
}

class RankingProgressBar extends StatelessWidget {
  const RankingProgressBar({
    required this.percent,
    required this.color,
    super.key,
  });

  final int percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final clamped = percent.clamp(0, 100) / 100.0;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return ClipRRect(
          borderRadius: BorderRadius.all(context.corners.full),
          child: Stack(
            children: [
              Container(height: 10.h, color: context.colors.grey100),
              FractionallySizedBox(
                widthFactor: value,
                child: Container(
                  height: 10.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color.withAlpha(180), color],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
