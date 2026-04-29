part of '../widgets.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    required this.errorMessage,
    required this.onRetry,
    this.retryButtonLabel = 'Retry',
    super.key,
  });

  final String errorMessage;
  final VoidCallback onRetry;
  final String retryButtonLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsetsGeometry.all(context.spaces.spacing600),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        // mainAxisSize: MainAxisSize.min,
        children: [
          TextWidget(
            errorMessage,
            style: context.textStyles.displayXLgBold20.copyWith(color: context.colors.textPrimary),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spaces.spacing400),
          ButtonPrimaryWidget(label: retryButtonLabel, onPressed: onRetry),
        ],
      ),
    );
  }
}
