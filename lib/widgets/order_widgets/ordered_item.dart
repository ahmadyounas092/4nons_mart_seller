import '../../constants/exports.dart';

Widget orderedItem(List<dynamic> orders) {
  return ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: orders.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      orders[index]["product_title"]
                          .toString()
                          .text
                          .color(darkGrey)
                          .fontFamily(semibold)
                          .make(),
                      Row(
                        children: [
                          "${orders[index]["quantity"]} x".text
                              .fontFamily(regular)
                              .make(),
                          5.widthBox,
                          Container(
                            width: 30,
                            height: 12.5,
                            color: Color(orders[index]["color"]),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      "${orders[index]["totalPrice"]}".numCurrency.text
                          .color(darkGrey)
                          .fontFamily(semibold)
                          .make(),
                      "Refundable".text.fontFamily(regular).make(),
                    ],
                  ),
                ],
              ),
              Divider(),
            ],
          );
        },
      ).box
      .color(whiteColor)
      .padding(EdgeInsets.all(15))
      .margin(EdgeInsets.symmetric(horizontal: 15))
      .roundedSM
      .shadowSm
      .make();
}
