import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import '../../firebase/firebase_constants.dart';
import 'package:path/path.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  // creating the new variable for the appbar info of the settings screen

  late QueryDocumentSnapshot snapshotData;

  RxBool isLoading = false.obs;

  // text editing controllers
  final userNameController = TextEditingController();
  final oldPassController = TextEditingController();
  final newPassController = TextEditingController();

  // for the image path and link
  var profileImagePath = "".obs;
  var profileImageLink = '';

  @override
  void onClose() {
    // Clear all data when controller is disposed
    userNameController.clear();
    oldPassController.clear();
    newPassController.clear();
    profileImagePath.value = "";
    profileImageLink = '';
    isLoading.value = false;
    super.onClose();
  }

  // functions here
  Future<void> changeImage(ImageSource source) async {
    final img = await ImagePicker().pickImage(source: source);
    if (img != null) {
      profileImagePath.value = img.path;
      update();
    }
  }

  void showImagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.photo_library),
                title: "Gallery".text.make(),
                onTap: () {
                  Get.back();
                  changeImage(ImageSource.gallery);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: "Camera".text.make(),
                onTap: () {
                  Get.back();
                  changeImage(ImageSource.camera);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.cancel),
                title: "Cancel".text.make(),
                onTap: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> uploadImage() async {
    if (File(profileImagePath.value).existsSync()) {
      var fileName = basename(profileImagePath.value);
      var destination = 'mart_app/${currentUser!.uid}/$fileName';
      Reference ref = FirebaseStorage.instance.ref().child(destination);
      await ref.putFile(File(profileImagePath.value));
      profileImageLink = await ref.getDownloadURL();
      // print("Image uploaded with URL: $profileImageLink");
    } else {
      // print(
      //   "File does not exist at the specified path: ${profileImagePath.value}",
      // );
      return; // Exit the method if the file does not exist
    }
  }

  Future<void> updateProfile({
    required String name,
    String? password,
    String? imageUrl,
  }) async {
    var store = firestore.collection(vendorsCollection).doc(currentUser!.uid);

    Map<String, dynamic> dataToUpdate = {"vendor_name": name};

    if (password != null) {
      dataToUpdate["password"] = password;
    }

    if (imageUrl != null && imageUrl.isNotEmpty) {
      dataToUpdate["imageUrl"] = imageUrl;
    }

    await store.set(dataToUpdate, SetOptions(merge: true));

    // print(
    //   "Profile updated with new details: Name: $name, Password: $password, Image URL: $imageUrl",
    // );
    isLoading(false);
  }

  Future<void> changeAuthPassword({oldPassword, newPassword}) async {
    final credentials = EmailAuthProvider.credential(
      email: currentUser!.email!,
      password: oldPassword,
    );

    await currentUser!
        .reauthenticateWithCredential(credentials)
        .then((value) {
          currentUser!.updatePassword(newPassword);
        })
        .catchError((error) {
          // print(error.toString());
        });
  }
}
