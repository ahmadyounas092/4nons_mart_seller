import 'dart:io';

import '../../constants/exports.dart';

class EditProfileScreen extends StatelessWidget {
  final String? username;
  final String? oldPass;

  const EditProfileScreen({super.key, this.username, this.oldPass});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    controller.userNameController.text = username ?? "";
    controller.oldPassController.text = '';
    return Scaffold(
      backgroundColor: indigoColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: whiteColor),
        title: SemiBoldText(text: "Edit Profile"),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
            padding: EdgeInsets.all(8),
            child: Column(
                children: [
                  Obx(
                        () =>
                    controller.profileImagePath.isEmpty
                        ? (controller.snapshotData['imageUrl'] != null &&
                        controller.snapshotData['imageUrl'].isNotEmpty
                        ? Image.network(
                      controller.snapshotData['imageUrl'],
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ).box.white.roundedFull
                        .clip(Clip.antiAlias)
                        .border(color: fontGrey, width: 1.5)
                        .padding(const EdgeInsets.all(2.5))
                        .make()
                        : Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: fontGrey,
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                      ),
                    ))
                        : (File(
                      controller.profileImagePath.value,
                    ).existsSync()
                        ? Image.file(
                      File(
                        controller.profileImagePath.value,
                      ),
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ).box.white.roundedFull
                        .clip(Clip.antiAlias)
                        .border(color: fontGrey, width: 1.5)
                        .padding(const EdgeInsets.all(2.5))
                        .make()
                        : Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: fontGrey,
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                      ),
                    )),
                  ),
        10.heightBox,
        MyButton(
          buttonName: "Change Image",
          buttonColor: orangeColor,
          padding: EdgeInsets.all(8),
          borderRadius: BorderRadius.circular(8),
          width: 120,
          style: TextStyle(fontFamily: semibold, color: whiteColor),
          onTap: () {
            controller.showImagePicker(context);
          },
        ),
        10.heightBox,
        Divider(color: whiteColor),
        15.heightBox,
        editProfileTextfields(context),
        ],
      ),
    ),)
    ,
    );
  }
}
