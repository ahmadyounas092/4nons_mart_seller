import '../../constants/exports.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    return Scaffold(
      backgroundColor: whiteColor,
      body: Obx(() => controller.screens[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: Colors.lightGreen.shade50,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: controller.items,
          currentIndex: controller.currentIndex.value,
          onTap: (index) {
            controller.selectedIndex(index);
          },
          unselectedItemColor: Colors.grey,
          selectedItemColor: tealColor,
        ),
      ),
    );
  }
}
