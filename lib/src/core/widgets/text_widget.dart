part of 'widgets.dart';

class TextWidget extends StatelessWidget {
  const TextWidget(
    this.text, {
    required this.style,
    this.textDirection,
    this.textAlign,
    this.maxLines,
    this.overflow,
    super.key,
  });

  final String? text;
  final TextStyle? style;
  final TextDirection? textDirection;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      style: style,
      textDirection: textDirection,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
