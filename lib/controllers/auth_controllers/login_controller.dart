import 'package:firebase_auth/firebase_auth.dart';
import 'package:sellerside_mart_app/constants/exports.dart';

import '../../firebase/firebase_constants.dart';

class LoginController extends GetxController {
  RxBool obsText = true.obs;
  RxBool isLoading = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // final FirebaseFirestore firestore = FirebaseFirestore.instance;
  // final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> login(context) async {
    isLoading.value = true;

    try {
      UserCredential? userCredential = await AuthController.instance
          .loginMethod(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
            context: context,
          );

      if (userCredential != null) {
        // Check if the user exists in vendors collection
        final vendorSnapshot =
            await firestore
                .collection('vendors')
                .where('email', isEqualTo: emailController.text.trim())
                .get();

        if (vendorSnapshot.docs.isNotEmpty) {
          // Vendor exists, proceed with login
          emailController.clear();
          passwordController.clear();

          // Update currentUser reference
          updateCurrentUser();

          VxToast.show(context, msg: "Login Successful!");
          Get.offAll(() => const Dashboard());
          Get.snackbar(
            "Loggedin",
            "Login Successful",
            backgroundColor: tealColor,
            colorText: whiteColor,
          );
        } else {
          // Vendor does not exist, sign out and show error
          await auth.signOut();
          VxToast.show(context, msg: "No vendor found with this account.");
        }
      }
    } catch (e) {
      VxToast.show(context, msg: "Email or Password is incorrect!");
      // print("Error during login: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
