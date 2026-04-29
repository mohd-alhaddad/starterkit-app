part of '../widgets.dart';

class WrapperConfirmCloseAppWidget extends StatefulWidget {
  const WrapperConfirmCloseAppWidget({required this.child, super.key});

  final Widget child;

  @override
  State<WrapperConfirmCloseAppWidget> createState() =>
      _WrapperConfirmCloseAppWidgetState();
}

class _WrapperConfirmCloseAppWidgetState
    extends State<WrapperConfirmCloseAppWidget> {
  DateTime? _lastBackPressTime;

  bool _handleBackPress() {
    final now = DateTime.now();

    if (_lastBackPressTime == null ||
        now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
      // First back press or more than 2 seconds since last press
      _lastBackPressTime = now;
      showToast('press_again_to_exit_app');
      return false; // Don't exit
    } else {
      // Second back press within 2 seconds
      return true; // Allow exit
    }
  }

  Future<void> _exitApp() async {
    if (Platform.isAndroid || Platform.isWindows || Platform.isLinux) {
      SystemNavigator.pop();
    } else if (Platform.isIOS || Platform.isMacOS) {
      exit(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldExit = _handleBackPress();
        if (shouldExit && mounted) {
          await _exitApp();
        }
      },
      child: widget.child,
    );
  }
}
