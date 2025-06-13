import '../../constants/exports.dart';

class SemiBoldText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final double? textSize;

  const SemiBoldText({
    super.key,
    required this.text,
    this.textColor,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return text.text
        .color(textColor ?? whiteColor)
        .fontFamily(semibold)
        .size(textSize)
        .make();
  }
}
