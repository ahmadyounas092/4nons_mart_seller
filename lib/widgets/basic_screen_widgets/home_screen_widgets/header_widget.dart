import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

Widget headerWidget() {
  // Check if user is logged in
  if (currentUser?.uid == null) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HomeButtons(
                title: "Products",
                count: "0",
                buttonColor: indigoColor,
                icon: icProducts,
              ),
              HomeButtons(
                title: "Orders",
                count: "0",
                buttonColor: tealColor,
                icon: icOrders,
              ),
            ],
          ),
          10.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HomeButtons(
                title: "Total Sales",
                count: "0",
                buttonColor: green,
                icon: icSales,
              ),
              HomeButtons(
                title: "Ratings",
                count: "0.0",
                buttonColor: orangeColor,
                icon: icStar,
              ),
            ],
          ),
        ],
      ),
    );
  }

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            StreamBuilder(
              stream: StoreServices.getAllProducts(currentUser!.uid),
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (!snapshot.hasData) {
                  return HomeButtons(
                    title: "Products",
                    count: "Loading...",
                    buttonColor: indigoColor,
                    icon: icProducts,
                  );
                } else {
                  var data = snapshot.data!.docs;
                  return HomeButtons(
                    title: "Products",
                    count: "${data.length}",
                    buttonColor: indigoColor,
                    icon: icProducts,
                  );
                }
              },
            ),
            StreamBuilder(
              stream: StoreServices.getAllOrders(currentUser!.uid),
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (!snapshot.hasData) {
                  return HomeButtons(
                    title: "Products",
                    count: "Loading...",
                    buttonColor: indigoColor,
                    icon: icProducts,
                  );
                } else {
                  var data = snapshot.data!.docs;
                  return HomeButtons(
                    title: "Orders",
                    count: "${data.length}",
                    buttonColor: tealColor,
                    icon: icOrders,
                  );
                }
              },
            ),
          ],
        ),
        10.heightBox,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            StreamBuilder<int>(
              stream: StoreServices.getAllSales(currentUser!.uid),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return HomeButtons(
                    title: "Total Sales",
                    count: "Loading...",
                    buttonColor: green,
                    icon: icSales,
                  );
                } else {
                  var data = snapshot.data;
                  return HomeButtons(
                    title: "Total Sales",
                    count: "$data",
                    buttonColor: green,
                    icon: icSales,
                  );
                }
              },
            ),
            StreamBuilder<double>(
              stream: StoreServices.calculateAverageRating(currentUser!.uid),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return HomeButtons(
                    title: "Ratings",
                    count: "Loading...",
                    buttonColor: orangeColor,
                    icon: icStar,
                  );
                } else {
                  var data = snapshot.data ?? 0.0;
                  return HomeButtons(
                    title: "Ratings",
                    count: data.toStringAsFixed(1),
                    buttonColor: orangeColor,
                    icon: icStar,
                  );
                }
              },
            ),
          ],
        ),
      ],
    ),
  );
}
