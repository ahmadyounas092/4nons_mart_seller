import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

class ChatController extends GetxController {
  final String buyerName;
  final String buyerId;

  ChatController({required this.buyerName, required this.buyerId});

  final chats = firestore.collection(chatsCollection);
  final sellerName = Get.find<DashboardController>().userName;
  final sellerId = currentUser!.uid;
  final messageController = TextEditingController();

  dynamic chatDocId;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getChatId();
  }

  Future<void> getChatId() async {
    isLoading.value = true;

    try {
      final snapshot =
          await chats
              .where("users", isEqualTo: {buyerId: null, sellerId: null})
              .limit(1)
              .get();

      if (snapshot.docs.isNotEmpty) {
        chatDocId = snapshot.docs.single.id;
      } else {
        final doc = await chats.add({
          "created_on": null,
          "last_msg": "",
          "users": {buyerId: null, sellerId: null},
          "toId": "",
          "fromId": "",
          "buyer_Name": buyerName,
          "seller_Name": sellerName,
        });
        chatDocId = doc.id;
      }
    } catch (e) {
      print("Error getting/creating chat ID: $e");
    }

    isLoading.value = false;
  }

  Future<void> sendMessage(String msg) async {
    if (msg.trim().isNotEmpty) {
      await chats.doc(chatDocId).update({
        "created_on": FieldValue.serverTimestamp(),
        "last_msg": msg,
        "toId": buyerId,
        "fromId": sellerId,
      });

      await chats.doc(chatDocId).collection(messagesCollection).add({
        "created_on": FieldValue.serverTimestamp(),
        "msg": msg,
        "uid": sellerId,
      });

      messageController.clear();
    }
  }
}
