import '../../../constants/exports.dart';

class OrderDetailsScreen extends StatelessWidget {
  final dynamic data;
  final List<dynamic> myOrders;

  const OrderDetailsScreen({
    super.key,
    required this.data,
    required this.myOrders,
  });

  double getTotalPrice() {
    return myOrders.fold(
      0.0,
      (total, item) => total + (item["totalPrice"] ?? 0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());

    // Initialize the controller values from the passed Firestore data
    controller.isConfirmed.value = data['order_confirmed'] ?? false;
    controller.onDelivery.value = data['order_on_delivery'] ?? false;
    controller.isDelivered.value = data['order_delivered'] ?? false;

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back, color: fontGrey).onTap(() {
            Get.back();
          }),
          title: BoldText(text: "Order Details", textColor: fontGrey),
        ),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              orderDeliverySection(data),
              35.heightBox,
              orderPaymentAddress(data),
              15.heightBox,
              "Ordered Items".text
                  .fontFamily(bold)
                  .color(darkGrey)
                  .size(15)
                  .make(),
              15.heightBox,
              orderedItem(myOrders),
              15.heightBox,
              "Total: ${getTotalPrice().numCurrency}".text
                  .fontFamily(bold)
                  .color(tealColor)
                  .size(16)
                  .make(),
              15.heightBox,
            ],
          ),
        ),
        bottomNavigationBar: Visibility(
          visible: !controller.isConfirmed.value,
          child: SizedBox(
            height: 60,
            child: MyButton(
              buttonName: "Confirm Order",
              style: TextStyle(fontFamily: bold, color: whiteColor),
              width: double.infinity,
              onTap: () {
                controller.isConfirmed.value = true;
                controller.getOrderStatus(
                  title: "order_confirmed",
                  status: controller.isConfirmed.value,
                  docId: data.id,
                );
              },
              borderRadius: BorderRadius.circular(12.5),
              padding: EdgeInsets.all(12),
              buttonColor: tealColor,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
