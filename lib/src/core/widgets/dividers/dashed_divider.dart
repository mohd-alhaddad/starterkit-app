part of '../widgets.dart';

class DashedDivider extends StatelessWidget {
  const DashedDivider({
    this.direction = Axis.horizontal,
    this.dashLength = 5.0,
    this.dashGap = 3.0,
    this.thickness = 1.0,
    this.color,
    this.indent = 0.0,
    this.endIndent = 0.0,
    super.key,
  });

  final Axis direction;
  final double dashLength;
  final double dashGap;
  final double thickness;
  final Color? color;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: direction == Axis.horizontal ? double.infinity : thickness,
      height: direction == Axis.horizontal ? thickness : double.infinity,
      child: CustomPaint(
        painter: _DashedLinePainter(
          direction: direction,
          dashLength: dashLength,
          dashGap: dashGap,
          thickness: thickness,
          color: context.colors.baseSecondary,
          indent: indent,
          endIndent: endIndent,
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter({
    required this.direction,
    required this.dashLength,
    required this.dashGap,
    required this.thickness,
    required this.color,
    required this.indent,
    required this.endIndent,
  });

  final Axis direction;
  final double dashLength;
  final double dashGap;
  final double thickness;
  final Color color;
  final double indent;
  final double endIndent;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    if (direction == Axis.horizontal) {
      final y = size.height / 2;
      var startX = indent;
      final maxX = max(0.0, size.width - endIndent);
      while (startX < maxX) {
        final dashEnd = min(startX + dashLength, maxX);
        canvas.drawLine(Offset(startX, y), Offset(dashEnd, y), paint);
        startX += dashLength + dashGap;
      }
    } else {
      final x = size.width / 2;
      var startY = indent;
      final maxY = max(0.0, size.height - endIndent);
      while (startY < maxY) {
        final dashEnd = min(startY + dashLength, maxY);
        canvas.drawLine(Offset(x, startY), Offset(x, dashEnd), paint);
        startY += dashLength + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter old) {
    return old.color != color ||
        old.dashLength != dashLength ||
        old.dashGap != dashGap ||
        old.thickness != thickness ||
        old.direction != direction ||
        old.indent != indent ||
        old.endIndent != endIndent;
  }
}
