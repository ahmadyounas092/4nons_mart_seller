import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  // creating the boolen values for the order confirmations

  RxBool isConfirmed = false.obs;
  RxBool onDelivery = false.obs;
  RxBool isDelivered = false.obs;

  RxList orders = [].obs;

  @override
  void onClose() {
    // Clear all data when controller is disposed
    isConfirmed.value = false;
    onDelivery.value = false;
    isDelivered.value = false;
    orders.clear();
    super.onClose();
  }

  Future<void> getOrdersById(dynamic data) async {
    for (var items in data['orders']) {
      if (items["vendor_id"] == currentUser!.uid) {
        orders.add(items);
      }
    }
  }

  // function for the order status

  Future<void> getOrderStatus({title, status, docId}) async {
    var orderStatus = firestore.collection(ordersCollection).doc(docId);
    await orderStatus.set({title: status}, SetOptions(merge: true));
  }
}
