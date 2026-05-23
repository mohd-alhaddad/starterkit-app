part of '../widgets.dart';

/// Submit button that's aware of [FormErrors.retryAfterSeconds]. When the
/// last response was a 429 with a `Retry-After` header, the button disables
/// itself, swaps its label to "Try again in Ns", and counts down once per
/// second until the window resets.
///
/// Drop in anywhere you'd use `ButtonPrimaryWidget` on a form submit:
///
///   RateLimitedSubmitButton(
///     errors: _errors,
///     isLoading: _submitting,
///     onPressed: _submit,
///     label: LocaleKeys.submit.tr(),
///   )
class RateLimitedSubmitButton extends StatefulWidget {
  const RateLimitedSubmitButton({
    super.key,
    required this.errors,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.prefixIcon,
  });

  final FormErrors errors;
  final VoidCallback onPressed;
  final String label;
  final bool isLoading;
  final Widget? prefixIcon;

  @override
  State<RateLimitedSubmitButton> createState() =>
      _RateLimitedSubmitButtonState();
}

class _RateLimitedSubmitButtonState extends State<RateLimitedSubmitButton> {
  Timer? _timer;
  int _secondsLeft = 0;

  @override
  void didUpdateWidget(covariant RateLimitedSubmitButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newSeconds = widget.errors.retryAfterSeconds ?? 0;
    final oldSeconds = oldWidget.errors.retryAfterSeconds ?? 0;
    if (newSeconds != oldSeconds && newSeconds > 0) {
      _start(newSeconds);
    }
  }

  void _start(int seconds) {
    _timer?.cancel();
    setState(() => _secondsLeft = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => _secondsLeft -= 1);
      if (_secondsLeft <= 0) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final waiting = _secondsLeft > 0;
    return ButtonPrimaryWidget(
      onPressed: waiting ? null : widget.onPressed,
      isLoading: widget.isLoading,
      prefixIcon: widget.prefixIcon,
      label: waiting
          ? LocaleKeys.try_again_in_seconds.tr(
              namedArgs: {'seconds': '$_secondsLeft'},
            )
          : widget.label,
    );
  }
}
