import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:sellerside_mart_app/constants/exports.dart';

Widget buyerChatWidget(DocumentSnapshot data) {
  final timeData =
      data['created_on'] == null
          ? DateTime.now()
          : (data['created_on'] as Timestamp).toDate();
  var formattedDateTime = DateFormat('dd MMM yyyy, hh:mm a').format(timeData);
  return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          "${data['msg']}".text
              .color(whiteColor)
              .fontFamily(semibold)
              .size(16)
              .make(),
          7.5.heightBox,
          // formattedDateTime.text.color(lightGrey).size(8).make(),
          formattedDateTime.text.color(lightGrey).size(8).make(),
        ],
      ).box
      .color(indigoColor)
      .margin(const EdgeInsets.only(bottom: 5, left: 3.5, right: 7.5))
      .padding(const EdgeInsets.only(left: 8.5, top: 6, bottom: 6, right: 6))
      .customRounded(
        const BorderRadius.only(
          bottomLeft: Radius.circular(17.5),
          topLeft: Radius.circular(17.5),
          topRight: Radius.circular(17.5),
        ),
      )
      .make();
}
