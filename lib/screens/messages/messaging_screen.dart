import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

import '../../constants/exports.dart';

class MessagingScreen extends StatelessWidget {
  const MessagingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(title: BoldText(text: "Messages", textColor: fontGrey)),
      body: StreamBuilder(
        stream: StoreServices.getMessages(currentUser!.uid),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator(color: indigoColor));
          } else if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: BoldText(text: "No Chats Available", textColor: fontGrey),
            );
          } else {
            var data = snapshot.data!.docs;
            return Padding(
              padding: EdgeInsets.all(8),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: List.generate(data.length, (index) {
                    final msg = data[index];
                    var time =
                        msg["created_on"] == null
                            ? DateTime.now()
                            : msg["created_on"].toDate();
                    var formattedTime = DateFormat('hh:mm a').format(time);
                    var formattedDate = DateFormat('dd MMM yyyy').format(time);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.5),
                          side: BorderSide(color: fontGrey, width: 0.5),
                        ),
                        tileColor: lightGrey,
                        onTap: () {
                          // Determine the correct buyer ID
                          String actualBuyerId;
                          String actualBuyerName = msg["buyer_Name"].toString();

                          // Get the buyer ID from the users map
                          Map<String, dynamic> users = msg["users"] ?? {};
                          actualBuyerId = users.keys.firstWhere(
                            (key) => key != currentUser!.uid,
                            orElse: () => msg["fromId"].toString(),
                          );

                          Get.to(
                            () => ChatScreen(
                              buyerName: actualBuyerName,
                              buyerId: actualBuyerId,
                            ),
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: purpleColor,
                          child: Icon(Icons.person, color: whiteColor),
                        ),
                        title: SemiBoldText(
                          text: "${msg["buyer_Name"]}",
                          textColor: fontGrey,
                        ),
                        subtitle: RegularText(
                          text: "${msg["last_msg"]}",
                          textColor: darkGrey,
                        ),
                        trailing: Column(
                          children: [
                            Spacer(),
                            SemiBoldText(
                              text: formattedTime,
                              textColor: darkGrey,
                            ),
                            RegularText(
                              text: formattedDate,
                              textColor: Colors.grey.shade400,
                            ),
                            10.heightBox,
                          ],
                        ),
                      ),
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
