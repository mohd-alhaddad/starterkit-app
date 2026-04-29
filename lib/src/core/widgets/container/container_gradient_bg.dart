part of '../widgets.dart';

class ContainerGradientBg extends StatelessWidget {
  const ContainerGradientBg({super.key, this.height, this.startColor});

  final double? height;
  final Color? startColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 240.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topCenter,
          end: AlignmentDirectional.bottomCenter,
          colors: [startColor ?? context.colors.primary500, context.colors.white],
        ),
      ),
    );
  }
}
