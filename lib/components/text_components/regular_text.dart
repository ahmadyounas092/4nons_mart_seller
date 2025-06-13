import '../../constants/exports.dart';

class RegularText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final double? textSize;

  const RegularText({
    super.key,
    required this.text,
    this.textColor,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return text.text
        .color(textColor ?? whiteColor)
        .fontFamily(regular)
        .size(textSize)
        .make();
  }
}
