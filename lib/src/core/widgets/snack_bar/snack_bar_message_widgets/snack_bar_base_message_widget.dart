part of '../../widgets.dart';

class SnackBarBaseMessageWidget extends StatelessWidget {
  const SnackBarBaseMessageWidget({
    required this.message,
    required this.backgroundColor,
    required this.icon,
    this.title,
    super.key,
  });

  final String? title;
  final String message;
  final Color backgroundColor;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return BlurWidget(
      sigmaX: 15,
      sigmaY: 15,
      borderRadius: BorderRadius.all(context.corners.lg),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(context.corners.lg),
          color: context.colors.blue50,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(context.spaces.spacing400),
              child: Row(
                children: [
                  icon,
                  SizedBox(width: context.spaces.spacing400),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (title != null)
                          TextWidget(
                            title,
                            style: context.textStyles.bodySmMedium12.copyWith(
                              color: context.colors.blue50,
                            ),
                          ),
                        TextWidget(
                          message,
                          style: context.textStyles.bodySmMedium12.copyWith(
                            color: context.colors.blue50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            IndicatorLinearProgressWithTimerWidget(
              duration: 5,
              progressColor: backgroundColor,
            ),
          ],
        ),
      ),
    );
  }
}
