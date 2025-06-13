import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/services/store_services.dart';

import '../../../constants/exports.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: purpleColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: purpleColor,
        title: BoldText(text: "Settings"),
        actions: [
          Icon(Icons.edit, color: whiteColor).onTap(() {
            Get.to(
              () => EditProfileScreen(
                username: controller.snapshotData['vendor_name'],
                oldPass: controller.snapshotData['password'],
              ),
            );
                    }),
          20.widthBox,
          SemiBoldText(text: "Logout", textSize: 15).onTap(() async {
            showDialog(
              context: context,
              builder: (context) {
                return LogoutDialog(
                  onTap: () async {
                    await AuthController.instance.signOut();
                  },
                );
              },
            );
          }),
          15.widthBox,
        ],
      ),
      body: StreamBuilder(
        stream: StoreServices.getProfileData(currentUser!.uid),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: whiteColor));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: BoldText(
                text: "Please turn on your internet & restart the app",
                textColor: whiteColor,
              ),
            );
          }

          try {
            controller.snapshotData = snapshot.data!.docs[0];

            return Column(
              children: [
                ListTile(
                  leading:
                      Image.network(
                        controller.snapshotData["imageUrl"],
                        width: 80,
                        height: 80,
                      ).box.roundedFull.clip(Clip.antiAlias).make(),
                  title: BoldText(
                    text: controller.snapshotData["vendor_name"].toString(),
                  ),
                  subtitle: RegularText(
                    text: controller.snapshotData["email"].toString(),
                  ),
                ),
                Divider(indent: 8, endIndent: 8),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: List.generate(settingsScreenTiles.length, (
                      index,
                    ) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          tileColor: Colors.white10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.5),
                          ),
                          onTap: () {
                            switch (index) {
                              case 0:
                                Get.to(() => ShopSettingsScreen());
                                break;
                              case 1:
                                Get.to(() => MessagingScreen());
                                break;
                            }
                          },
                          leading: Icon(
                            settingsScreenTiles[index]["icon"] as IconData,
                            color: whiteColor,
                          ),
                          title: RegularText(
                            text:
                                settingsScreenTiles[index]["title"].toString(),
                            textColor: whiteColor,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            );
          } catch (e) {
            return Center(
              child: BoldText(
                text: "Something went wrong. Try restarting the app.",
                textColor: whiteColor,
              ),
            );
          }
        },
      ),
    );
  }
}
