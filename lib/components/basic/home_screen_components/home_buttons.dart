import '../../../constants/exports.dart';

class HomeButtons extends StatelessWidget {
  final String title;
  final String count;
  final Color? buttonColor;
  final String icon;

  const HomeButtons({
    super.key,
    required this.title,
    required this.count,
    this.buttonColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BoldText(text: title, textSize: 16),
                  BoldText(text: count, textSize: 20),
                ],
              ),
            ),
            Image.asset(icon, width: 40, color: whiteColor),
          ],
        ).box
        .color(buttonColor ?? indigoColor)
        .customRounded(BorderRadius.circular(12.5))
        .padding(EdgeInsets.all(8))
        .size(context.screenWidth * 0.4, 80)
        .make();
  }
}
