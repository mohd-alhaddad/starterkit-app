part of '../widgets.dart';

enum SnackBarPosition { top, bottom }

// void showSnackBarApp(
//   BuildContext context, {
//   required WidgetBuilder builder,
//   SnackBarPosition position = SnackBarPosition.top,
//   int seconds = 5,
// }) {
//   final overlay = Overlay.of(context);
//   late OverlayEntry overlayEntry;
//
//   overlayEntry = OverlayEntry(
//     builder: (context) => Positioned(
//       top: position == SnackBarPosition.top
//           ? context.statusTopHeight + context.spaces.spacing400
//           : null,
//       bottom: position == SnackBarPosition.bottom
//           ? context.statusBottomHeight
//           : null,
//       left: context.spaces.spacing400,
//       right: context.spaces.spacing400,
//       child: Material(
//         color: Colors.transparent,
//         child: Dismissible(
//           key: UniqueKey(),
//           onDismissed: (_) => overlayEntry.remove(),
//           child: builder(context),
//         ),
//       ),
//     ),
//   );
//
//   overlay.insert(overlayEntry);
//
//   Future.delayed(Duration(seconds: seconds), () {
//     if (overlayEntry.mounted) {
//       overlayEntry.remove();
//     }
//   });
// }
//
// void showErrorSnackBar(BuildContext context, String message) {
//   showSnackBarApp(
//     context,
//     builder: (_) => SnackBarErrorMessageWidget(message: message),
//   );
// }
//
// void showSuccessSnackBar(BuildContext context, String message) {
//   showSnackBarApp(
//     context,
//     builder: (_) => SnackBarSuccessMessageWidget(message: message),
//   );
// }
