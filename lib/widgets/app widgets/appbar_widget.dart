import 'package:sellerside_mart_app/constants/exports.dart';

AppBar appBarWidget(String title){
  return AppBar(
    backgroundColor: whiteColor,
    automaticallyImplyLeading: false,
    title: title.text.fontFamily(semibold).color(fontGrey).make(),
  );
}