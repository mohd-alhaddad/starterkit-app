part of '../widgets.dart';

class CustomIndexedStackWidget extends StatelessWidget {
  const CustomIndexedStackWidget({
    required this.index,
    required this.children,
    super.key,
  });

  final int index;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(children.length, (i) {
        final isVisible = i == index;
        return Offstage(
          offstage: !isVisible,
          child: TickerMode(
            enabled: isVisible,
            child: children[i],
          ),
        );
      }),
    );
  }
}
