part of '../widgets.dart';

class FieldValidationErrorWidget extends StatelessWidget {
  const FieldValidationErrorWidget({required this.errorText, super.key});

  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: context.spaces.spacing100),
      child: Row(
        mainAxisAlignment: context.language(
          MainAxisAlignment.start,
          MainAxisAlignment.end,
        ),
        children: [
          Flexible(
            child: TextWidget(
              errorText,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.red600,
              ),
              textAlign: context.textAlign,
            ),
          ),
        ],
      ),
    );
  }
}
