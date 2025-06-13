import 'package:sellerside_mart_app/constants/exports.dart';

Widget descriptionSectionWidget(data) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SemiBoldText(text: "Description", textColor: darkGrey),
        5.heightBox,
        RegularText(
          text:
              "${data["p_desc"]}",
          textColor: darkGrey,
        ),
      ],
    ),
  );
}
