import 'package:firebase_auth/firebase_auth.dart';
import '../../constants/exports.dart';
import '../../firebase/firebase_constants.dart';

class AuthController extends GetxController {
  // create instance of the auth controller for better experience
  static AuthController get instance => Get.find();

  // login method
  Future<UserCredential?> loginMethod({email, password, context}) async {
    UserCredential? userCredential;

    try {
      userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      VxToast.show(context, msg: e.message ?? e.toString());
    }
    return userCredential;
  }

  // signout method
  Future<void> signOut({context}) async {
    try {
      // Clear all GetX controllers to remove cached data
      Get.delete<DashboardController>(force: true);
      Get.delete<ProfileController>(force: true);
      Get.delete<ProductsController>(force: true);
      Get.delete<OrderController>(force: true);
      Get.delete<ShopController>(force: true);

      await auth.signOut();

      // Update currentUser reference
      updateCurrentUser();

      // go to your login or auth screens
      Get.offAll(() => LoginScreen());
    } on FirebaseAuthException catch (e) {
      VxToast.show(context, msg: e.message ?? e.toString());
    }
  }
}
