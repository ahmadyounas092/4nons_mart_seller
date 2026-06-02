import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

class ShopController extends GetxController {
  RxBool isLoading = false.obs;

  // text editing controllers for the text fields in the shop settings
  final shopNameController = TextEditingController();
  final shopAddressController = TextEditingController();
  final shopMobileController = TextEditingController();
  final shopWebsiteController = TextEditingController();
  final shopDescriptionController = TextEditingController();

  @override
  void onClose() {
    // Clear all data when controller is disposed
    shopNameController.clear();
    shopAddressController.clear();
    shopMobileController.clear();
    shopWebsiteController.clear();
    shopDescriptionController.clear();
    isLoading.value = false;
    super.onClose();
  }

  Future<void> updateShopDetails({
    required String shopName,
    required String shopAddress,
    required String shopMobile,
    required String shopWebsite,
    required String shopDescription,
  }) async {
    isLoading.value = true;
    var storeShopData = firestore
        .collection(shopCollection)
        .doc(currentUser!.uid);
    await storeShopData.set({
      "shop_name": shopName,
      "shop_address": shopAddress,
      "shop_mobile": shopMobile,
      "shop_website": shopWebsite,
      "shop_description": shopDescription,
    }, SetOptions(merge: true));
    isLoading.value = false;

    Get.snackbar(
      "Update Complete",
      "Shop details added successfully",
      backgroundColor: green,
      colorText: whiteColor,
    );
    shopNameController.clear();
    shopAddressController.clear();
    shopMobileController.clear();
    shopWebsiteController.clear();
    shopDescriptionController.clear();
  }
}
