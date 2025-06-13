import 'package:sellerside_mart_app/constants/exports.dart';

Widget productDropdown(
  String hint,
  List<String> list,
  RxString dropValue,
  ProductsController controller,
) {
  return Obx(
    () =>
        DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                hint: RegularText(text: hint, textColor: fontGrey),
                value: dropValue.value == "" ? null : dropValue.value,
                isExpanded: true,
                items:
                    list.map((e) {
                      return DropdownMenuItem<String>(
                        value: e,
                        child: BoldText(text: e, textColor: tealColor),
                      );
                    }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    if (hint == "Choose category") {
                      controller.subcategoryValue.value = "";
                      controller.populatedSubcategoryList(value);
                    }
                    dropValue.value = value;
                  }
                },
              ),
            ).box.white
            .padding(EdgeInsets.symmetric(horizontal: 10))
            .roundedSM
            .make(),
  );
}
