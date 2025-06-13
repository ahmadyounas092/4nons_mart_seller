import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';
import '../../../constants/exports.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductsController());
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarWidget("Products"),
      body: StreamBuilder(
        stream: StoreServices.getAllProducts(currentUser!.uid),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator(color: indigoColor));
          } else if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: BoldText(
                text: "No Products To Show!",
                textColor: fontGrey,
              ),
            );
          } else {
            var data = snapshot.data!.docs;
            return Padding(
              padding: const EdgeInsets.all(8),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: List.generate(data.length, (index) {
                    final product = data[index];
                    return Card(
                      elevation: 2.0,
                      child: ListTile(
                        tileColor: whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.5),
                        ),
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
                          text: "${product["p_name"]}",
                          textColor: fontGrey,
                        ),
                        subtitle: Row(
                          children: [
                            RegularText(
                              text: "${product["p_price"]}".numCurrency,
                              textColor: darkGrey,
                            ),
                            10.widthBox,
                            BoldText(
                              text:
                                  product["is_featured"] == true
                                      ? "Featured"
                                      : "",
                              textColor: green,
                            ),
                          ],
                        ),
                        trailing: VxPopupMenu(
                          menuBuilder: () {
                            return Column(
                                  children: List.generate(popupMenuTiles.length, (
                                    i,
                                  ) {
                                    return Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Row(
                                        children: [
                                          Icon(
                                            popupMenuTiles[i]["icon"]
                                                as IconData,
                                            color:
                                                product["featured_id"] ==
                                                            currentUser!.uid &&
                                                        i == 0
                                                    ? green
                                                    : darkGrey,
                                          ),
                                          10.widthBox,
                                          RegularText(
                                            text:
                                                product["featured_id"] ==
                                                            currentUser!.uid &&
                                                        i == 0
                                                    ? "Remove Feature"
                                                    : popupMenuTiles[i]["title"]
                                                        .toString(),
                                            textColor: fontGrey,
                                          ),
                                        ],
                                      ).onTap(() {
                                        switch (i) {
                                          case 0:
                                            if (product["is_featured"]) {
                                              controller.removeFeatured(
                                                product.id,
                                              );
                                              VxToast.show(
                                                context,
                                                msg: "Removed from featured",
                                                textColor: red,
                                                bgColor: whiteColor,
                                              );
                                            } else {
                                              controller.addFeatured(
                                                product.id,
                                              );
                                              VxToast.show(
                                                context,
                                                msg: "Added to featured",
                                                textColor: green,
                                                bgColor: whiteColor,
                                              );
                                            }
                                            break;
                                          case 1:
                                            controller.removeProduct(
                                              product.id,
                                            );
                                            VxToast.show(
                                              context,
                                              msg: "Removed successfully",
                                              textColor: red,
                                              bgColor: whiteColor,
                                            );
                                            break;
                                          default:
                                        }
                                      }),
                                    );
                                  }),
                                ).box.white
                                .width(200)
                                .padding(EdgeInsets.symmetric(vertical: 10))
                                .customRounded(BorderRadius.circular(15))
                                .make();
                          },
                          clickType: VxClickType.singleClick,
                          child: Icon(Icons.more_vert_rounded),
                        ),
                        onTap: () {
                          Get.to(() => ProductDetailsScreen(data: product));
                        },
                      ),
                    );
                  }),
                ),
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await controller.getCategories();
          controller.populatedCategoryList();
          Get.to(() => AddProductScreen());
        },
        backgroundColor: tealColor,
        child: Icon(Icons.add, color: whiteColor),
      ),
    );
  }
}
