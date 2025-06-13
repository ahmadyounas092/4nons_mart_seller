import 'package:sellerside_mart_app/constants/exports.dart';

Widget colorSectionWidget(data) {
  // Normalize the p_colors into a list of ints
  List<int> colorList = [];

  if (data["p_colors"] is List) {
    colorList = List<int>.from(data["p_colors"]);
  } else if (data["p_colors"] is int) {
    colorList = [data["p_colors"]];
  }

  return Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 100,
                child: "Color: ".text.size(16).color(textfieldGrey).make(),
              ),
              Row(
                children: List.generate(colorList.length, (index) {
                  return VxBox()
                      .size(35, 35)
                      .roundedFull
                      .margin(const EdgeInsets.symmetric(horizontal: 4))
                      .color(Color(colorList[index]))
                      .make();
                }),
              ),
            ],
          ),
          10.heightBox,
          Row(
            children: [
              SizedBox(
                width: 100,
                child: "Quantity: ".text.size(16).color(textfieldGrey).make(),
              ),
              RegularText(text: "${data["p_quantity"]}", textColor: fontGrey),
            ],
          ),
        ],
      ).box.white
      .margin(EdgeInsets.symmetric(horizontal: 8))
      .padding(EdgeInsets.all(10))
      .customRounded(
        const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      )
      .shadowSm
      .make();
}
