import 'package:sellerside_mart_app/constants/exports.dart';

Widget orderDeliverySection(dynamic data) {
  final controller = Get.find<OrderController>();
  // controller.isConfirmed.value = data["order_confirmed"];
  // controller.onDelivery.value = data["order_on_delivery"];
  // controller.isDelivered.value = data["order_delivered"];
  return Visibility(
    visible: controller.isConfirmed.value,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Card(
        elevation: 2.0,
        child:
            Column(
                  children: [
                    BoldText(
                      text: "Order Status",
                      textColor: green,
                      textSize: 18,
                    ),
                    SwitchListTile(
                      activeThumbColor: green,
                      value: true,
                      onChanged: (value) {},
                      title: BoldText(text: "Placed", textColor: fontGrey),
                    ),
                    SwitchListTile(
                      activeThumbColor: green,
                      value: controller.isConfirmed.value,
                      onChanged: (value) {
                        controller.isConfirmed.value = value;
                        controller.getOrderStatus(
                          title: "order_confirmed",
                          status: value,
                          docId: data.id,
                        );
                      },
                      title: BoldText(text: "Confirmed", textColor: fontGrey),
                    ),
                    SwitchListTile(
                      activeThumbColor: green,
                      value: controller.onDelivery.value,
                      onChanged: (value) {
                        controller.onDelivery.value = value;
                        controller.getOrderStatus(
                          title: "order_on_delivery",
                          status: value,
                          docId: data.id,
                        );
                      },
                      title: BoldText(text: "on Delivery", textColor: fontGrey),
                    ),
                    SwitchListTile(
                      activeThumbColor: green,
                      value: controller.isDelivered.value,
                      onChanged: (value) {
                        controller.isDelivered.value = value;
                        controller.getOrderStatus(
                          title: "order_delivered",
                          status: value,
                          docId: data.id,
                        );
                      },
                      title: BoldText(text: "Delivered", textColor: fontGrey),
                    ),
                  ],
                ).box.white
                .customRounded(BorderRadius.circular(12.5))
                .padding(EdgeInsets.all(2.5))
                .make(),
      ),
    ),
  );
}
