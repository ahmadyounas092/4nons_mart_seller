import '../../constants/exports.dart';

class ShopSettingsScreen extends StatelessWidget {
  const ShopSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ShopController());
    return Obx(
      () => Scaffold(
        backgroundColor: indigoColor,
        appBar: AppBar(
          iconTheme: IconThemeData(color: whiteColor),
          title: SemiBoldText(text: "Shop Settings"),
          actions: [
            controller.isLoading.value
                ? CircularProgressIndicator(color: whiteColor)
                : SemiBoldText(text: "Save", textSize: 16).onTap(() {
                  controller.updateShopDetails(
                    shopName: controller.shopNameController.text.trim(),
                    shopAddress: controller.shopAddressController.text.trim(),
                    shopMobile: controller.shopMobileController.text.trim(),
                    shopWebsite: controller.shopWebsiteController.text.trim(),
                    shopDescription:
                        controller.shopDescriptionController.text.trim(),
                  );
                }),
            15.widthBox,
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                TextFormField(
                  controller: controller.shopNameController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  maxLines: 1,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    label: SemiBoldText(text: "Shop Name"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    hintText: "e.g 4nons mart...",
                    hintStyle: TextStyle(color: lightGrey),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  controller: controller.shopAddressController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  maxLines: 1,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    label: SemiBoldText(text: "Shop Address"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    hintText: "Address of your shop",
                    hintStyle: TextStyle(color: lightGrey),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  controller: controller.shopMobileController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  maxLines: 1,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    label: SemiBoldText(text: "Shop Mobile"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    hintText: "e.g +923001234567.",
                    hintStyle: TextStyle(color: lightGrey),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  controller: controller.shopWebsiteController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  maxLines: 1,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    label: SemiBoldText(text: "Shop Website"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    hintText: "e.g https://4nons.mart",
                    hintStyle: TextStyle(color: lightGrey),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  controller: controller.shopDescriptionController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  maxLines: 4,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    label: SemiBoldText(text: "Description"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    hintText: "Tell us about your shop details",
                    hintStyle: TextStyle(color: lightGrey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
