import '../../constants/exports.dart';

class BoldText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final double? textSize;

  const BoldText({
    super.key,
    required this.text,
    this.textColor,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return text.text
        .color(textColor ?? whiteColor)
        .fontFamily(bold)
        .size(textSize)
        .make();
  }
}
