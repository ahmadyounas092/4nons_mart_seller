import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

import '../../../constants/exports.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarWidget("Orders"),
      body: StreamBuilder(
        stream: StoreServices.getAllOrders(currentUser!.uid),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator(color: indigoColor));
          } else if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: BoldText(text: "No Orders Yet", textColor: fontGrey),
            );
          } else {
            var data = snapshot.data!.docs;

            return Padding(
              padding: const EdgeInsets.all(8),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: List.generate(data.length, (index) {
                    final orderedItem = data[index];
                    var date =
                        orderedItem["order_date"] == null
                            ? DateTime.now()
                            : orderedItem["order_date"].toDate();
                    var formattedDate = DateFormat('dd MMM yyyy').format(date);

                    // Filter only the orders sold by current user
                    final ordersList = List.from(orderedItem["orders"] ?? []);
                    final myOrders =
                        ordersList
                            .where(
                              (item) => item["vendor_id"] == currentUser!.uid,
                            )
                            .toList();
                    final myTotal = myOrders.fold<double>(
                      0,
                      (double sum, item) => sum + (item["totalPrice"] ?? 0),
                    );

                    return Card(
                      elevation: 1.0,
                      child:
                          ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.5),
                            ),
                            tileColor: textfieldGrey,
                            title: BoldText(
                              text: "${orderedItem["order_id"]}",
                              textColor: indigoColor,
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.calendar_month, color: fontGrey),
                                    10.widthBox,
                                    RegularText(
                                      text: formattedDate,
                                      textColor: fontGrey,
                                    ),
                                  ],
                                ),
                                2.5.heightBox,
                                Row(
                                  children: [
                                    Icon(Icons.payment, color: fontGrey),
                                    10.widthBox,
                                    SemiBoldText(text: "Unpaid", textColor: orangeColor),
                                  ],
                                ),
                              ],
                            ),
                            trailing: BoldText(
                              text:
                                  "$myTotal".numCurrency,
                              textColor: green,
                            ),
                            onTap: () {
                              Get.to(
                                () => OrderDetailsScreen(
                                  data: orderedItem,
                                  myOrders: myOrders,
                                ),
                              );
                            },
                          ).box.margin(EdgeInsets.only(bottom: 4)).make(),
                    );
                  }),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
