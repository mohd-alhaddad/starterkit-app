part of 'extensions.dart';

extension WidgetExtension on Widget {
  /// add rotation to parent widget
  Widget rotate({
    int? quarterTurns,
    Offset? origin,
  }) =>
      RotatedBox(quarterTurns: quarterTurns ?? 2, child: this);

  Widget transformRotate({
    required double angle,
    bool transformHitTests = true,
    Offset? origin,
  }) =>
      Transform.rotate(
        angle: angle,
        child: this,
      );

  /// add rotation to parent widget
  Widget trEn({
    int? angle,
  }) =>
      Builder(
        builder: (context) => RotatedBox(
          quarterTurns:
              Directionality.of(context) == TextDirection.ltr ? 0 : angle ?? 2,
          child: this,
        ),
      );
  //TODO: enhance and replace it with tr ext
  Widget translateAr({
    int? angle,
  }) =>
      Builder(
        builder: (context) => RotatedBox(
          quarterTurns:
              Directionality.of(context) == TextDirection.rtl ? 0 : angle ?? 2,
          child: this,
        ),
      );

  // Shortcut methods for tr with specific angles
  Widget get tr => trEn();
  Widget get tr1 => trEn(angle: 1);
  Widget get tr2 => trEn(angle: 2);
  Widget get tr3 => trEn(angle: 3);
  Widget get tr4 => trEn(angle: 4);

  // Shortcut methods for translate with specific angles
  Widget get translate => translateAr();
  Widget get translate1 => translateAr(angle: 1);
  Widget get translate2 => translateAr(angle: 2);
  Widget get translate3 => translateAr(angle: 3);
  Widget get translate4 => translateAr(angle: 4);
}
