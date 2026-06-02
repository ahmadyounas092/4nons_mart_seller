import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

Widget popularProductsWidget() {
  // Check if user is logged in
  if (currentUser?.uid == null) {
    return Center(child: BoldText(text: "Please login to view products"));
  }

  return StreamBuilder(
    stream: StoreServices.getAllProducts(currentUser!.uid),
    builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
      if (!snapshot.hasData) {
        return Center(child: BoldText(text: "No Popular Products"));
      } else {
        var data = snapshot.data!.docs;
        data = data.sortedBy(
          (a, b) => b["p_wishlist"].length.compareTo(a["p_wishlist"].length),
        );
        return ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) {
            final product = data[index];
            return Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8, bottom: 6),
              child: Card(
                elevation: 2.0,
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.5),
                  ),
                  tileColor: whiteColor,
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12.5),
                    child: Image.network(
                      product["p_imgs"][0],
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: BoldText(
                    text: product["p_name"].toString(),
                    textColor: fontGrey,
                  ),
                  subtitle: RegularText(
                    text: "${product["p_price"]}".numCurrency,
                    textColor: darkGrey,
                  ),
                  onTap: () {
                    Get.to(() => ProductDetailsScreen(data: product));
                  },
                ),
              ),
            );
          },
        );
      }
    },
  );
}
