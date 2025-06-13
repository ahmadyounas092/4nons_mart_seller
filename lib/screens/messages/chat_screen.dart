import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/controllers/chat_controllers/chat_controller.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

import '../../firebase/firebase_constants.dart';

class ChatScreen extends StatelessWidget {
  final String buyerName;
  final String buyerId;

  const ChatScreen({super.key, required this.buyerName, required this.buyerId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      ChatController(buyerName: buyerName, buyerId: buyerId),
    );

    return Scaffold(
      appBar: AppBar(title: BoldText(text: buyerName, textColor: fontGrey)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Obx(
              () =>
                  controller.isLoading.value
                      ? Expanded(
                        child: Center(
                          child: CircularProgressIndicator(color: indigoColor),
                        ),
                      )
                      : Expanded(
                        child: StreamBuilder(
                          stream: StoreServices.getAllChats(
                            controller.chatDocId.toString(),
                          ),
                          builder: (
                            context,
                            AsyncSnapshot<QuerySnapshot> snapshot,
                          ) {
                            if (!snapshot.hasData) {
                              return Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation(
                                    indigoColor,
                                  ),
                                ),
                              );
                            } else {
                              return ListView.builder(
                                itemCount: snapshot.data!.docs.length,
                                itemBuilder: (context, index) {
                                  var data = snapshot.data!.docs[index];
                                  bool isSellerMessage =
                                      data["uid"] == currentUser!.uid;

                                  return Align(
                                    alignment:
                                        isSellerMessage
                                            ? Alignment.centerRight
                                            : Alignment.centerLeft,
                                    child:
                                        isSellerMessage
                                            ? sellerChatWidget(data).box
                                                .margin(
                                                  const EdgeInsets.only(top: 5),
                                                )
                                                .make()
                                            : buyerChatWidget(data).box
                                                .margin(
                                                  const EdgeInsets.only(top: 5),
                                                )
                                                .make(),
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ),
            ),
            10.heightBox,
            SizedBox(
              height: 56,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.messageController,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12.5),
                            bottomLeft: Radius.circular(12.5),
                          ),
                          borderSide: BorderSide(
                            color: indigoColor,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12.5),
                            bottomLeft: Radius.circular(12.5),
                          ),
                          borderSide: BorderSide(
                            color: indigoColor,
                            width: 1.5,
                          ),
                        ),
                        hintText: "Write a message...",
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.sendMessage(controller.messageController.text);
                    },
                    child:
                        const Icon(Icons.send, color: whiteColor).box
                            .padding(const EdgeInsets.all(20))
                            .color(indigoColor)
                            .customRounded(
                              const BorderRadius.only(
                                topRight: Radius.circular(12.5),
                                bottomRight: Radius.circular(12.5),
                              ),
                            )
                            .make(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
