part of '../widgets.dart';

/// Tiny red helper text mounted directly under a form field. Pulls the first
/// error message from [errors] keyed by [name] and renders nothing if the
/// field is clean. Mirrors the API's 422 errors shape one-to-one — the
/// `name` you pass MUST match the validation rule key on the backend (e.g.
/// `email`, `password_confirmation`, `current_password`).
///
///   TextFieldWidget(controller: _email, labelText: 'Email'),
///   FieldErrorText(name: 'email', errors: _errors),
class FieldErrorText extends StatelessWidget {
  const FieldErrorText({super.key, required this.name, required this.errors});

  final String name;
  final FormErrors errors;

  @override
  Widget build(BuildContext context) {
    final msg = errors.fieldError(name);
    if (msg == null) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 4.h, start: 4.w, bottom: 2.h),
      child: TextWidget(
        msg,
        style: context.textStyles.bodySmRegular12.copyWith(
          color: context.colors.red600,
        ),
      ),
    );
  }
}
