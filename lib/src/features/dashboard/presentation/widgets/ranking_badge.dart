import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

class RankingBadge extends StatefulWidget {
  const RankingBadge({
    required this.tier,
    this.size = 84,
    this.pulse = true,
    super.key,
  });

  final String? tier;
  final double size;
  final bool pulse;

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

  String _tierLabel() {
    switch (widget.tier) {
      case 'gold':
        return 'GOLD';
      case 'silver':
        return 'SILVER';
      case 'bronze':
        return 'BRONZE';
      default:
        return '—';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _tierColor(context);
    return AnimatedBuilder(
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
                    gradient: RadialGradient(
                      colors: [color.withAlpha(255), color.withAlpha(140)],
                      radius: 0.85,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withAlpha(120),
                        blurRadius: 28,
                        spreadRadius: 2 + t * 4,
                      ),
                    ],
                  ),
                  child: Center(
                    child: TextWidget(
                      _tierLabel(),
                      style: context.textStyles.bodyMdMedium14.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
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
