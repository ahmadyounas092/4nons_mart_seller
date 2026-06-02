import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

class DashboardController extends GetxController {
  @override
  void onInit() {
    getUserName();
    super.onInit();
  }

  @override
  void onClose() {
    // Clear data when controller is disposed
    userName.value = "";
    currentIndex.value = 0;
    super.onClose();
  }

  RxInt currentIndex = 0.obs;
  RxString userName = "".obs;

  final List<Widget> screens = [
    HomeScreen(),
    ProductsScreen(),
    OrdersScreen(),
    SettingsScreen(),
  ];

  final List<BottomNavigationBarItem> items = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(
      icon: Icon(Icons.local_mall_outlined),
      label: "Products",
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.assignment_outlined),
      label: "Orders",
    ),
    BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
  ];

  void selectedIndex(int index) {
    currentIndex.value = index;
  }

  Future<void> getUserName() async {
    try {
      var snapshot =
          await firestore
              .collection(vendorsCollection)
              .where("id", isEqualTo: currentUser!.uid)
              .get();

      if (snapshot.docs.isNotEmpty) {
        userName.value = snapshot.docs.first["vendor_name"] ?? "";
      } else {
        userName.value = "Unknown Vendor"; // Or leave it empty
      }
    } catch (e) {
      // print("Error getting user name: $e");
      userName.value = "Error";
    }
    // print(userName);
  }
}
