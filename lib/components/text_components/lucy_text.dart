import '../../constants/exports.dart';

class LucyText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final double? textSize;

  const LucyText({
    super.key,
    required this.text,
    this.textColor,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return text.text
        .color(textColor ?? whiteColor)
        .fontFamily(lucy)
        .fontWeight(FontWeight.bold)
        .size(textSize)
        .make();
  }
}
