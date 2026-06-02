import 'package:sellerside_mart_app/constants/exports.dart';

Widget productImages({required String label, required Function()? onTap}) {
  return label.text.bold
      .makeCentered()
      .box
      .margin(EdgeInsets.symmetric(horizontal: 5))
      .color(Colors.white24)
      .size(100, 100)
      .roundedSM
      .make()
      .onTap(onTap);
}
