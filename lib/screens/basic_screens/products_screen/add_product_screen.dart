// Your imports remain the same
import '../../../constants/exports.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductsController>();

    if (controller.category.isEmpty) {
      controller.getCategories().then((_) {
        controller.populatedCategoryList();
      });
    }

    return Scaffold(
      backgroundColor: tealColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: BoldText(text: "Add Product", textColor: whiteColor),
        leading: Icon(Icons.arrow_back, color: whiteColor).onTap(() {
          Get.back();
        }),
        actions: [
          Obx(
            () =>
                controller.isLoading.value
                    ? CircularProgressIndicator(color: whiteColor)
                    : BoldText(
                      text: "Save",
                      textColor: whiteColor,
                      textSize: 17,
                    ).onTap(() async {
                      if (!controller.formKey.currentState!.validate()) {
                        return;
                      }

                      if (controller.categoryValue.value.isEmpty) {
                        VxToast.show(context, msg: "Please select a category");
                        return;
                      }

                      if (controller.subcategoryValue.value.isEmpty) {
                        VxToast.show(
                          context,
                          msg: "Please select a subcategory",
                        );
                        return;
                      }

                      if (!controller.productImagesList.any(
                        (image) => image != null,
                      )) {
                        VxToast.show(
                          context,
                          msg: "Please select at least one product image",
                        );
                        return;
                      }

                      if (controller.selectedColorIndex.value == -1) {
                        VxToast.show(
                          context,
                          msg: "Please select a product color",
                        );
                        return;
                      }

                      await controller.uploadProduct();
                      if (context.mounted) {
                        controller.clearProductForm();
                        VxToast.show(context, msg: "Uploaded Successfully");
                      }
                    }),
          ),
          10.widthBox,
        ],
      ),
      body: Form(
        key: controller.formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // All text fields include validator
                TextFormField(
                  validator:
                      (value) =>
                          value!.trim().isEmpty
                              ? "Please add product name"
                              : null,
                  controller: controller.productNameController,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  decoration: InputDecoration(
                    label: SemiBoldText(text: "Product Name"),
                    hintText: "e.g Laptop...",
                    hintStyle: TextStyle(color: lightGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  validator:
                      (value) =>
                          value!.trim().isEmpty
                              ? "Please add product description"
                              : null,
                  controller: controller.productDescriptionController,
                  maxLines: 4,
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  decoration: InputDecoration(
                    label: SemiBoldText(text: "Product Description"),
                    hintText: "Details of product",
                    hintStyle: TextStyle(color: lightGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  validator:
                      (value) =>
                          value!.trim().isEmpty
                              ? "Please add product price"
                              : null,
                  controller: controller.productPriceController,
                  keyboardType: TextInputType.numberWithOptions(),
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  decoration: InputDecoration(
                    label: SemiBoldText(text: "Product Price"),
                    hintText: "e.g 10,000...",
                    hintStyle: TextStyle(color: lightGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return "Please add product rating";
                    }
                    final rating = double.tryParse(value);
                    if (rating == null) return "Please enter a valid number";
                    if (rating > 5) return "Rating can't be more than 5";
                    if (rating < 0) return "Rating can't be less than 0";
                    return null;
                  },
                  controller: controller.productRatingController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  decoration: InputDecoration(
                    label: SemiBoldText(text: "Product Rating"),
                    hintText: "e.g. 4.5",
                    hintStyle: TextStyle(color: lightGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                  ),
                ),
                10.heightBox,
                TextFormField(
                  validator:
                      (value) =>
                          value!.trim().isEmpty
                              ? "Please add product quantity"
                              : null,
                  controller: controller.productQuantityController,
                  keyboardType: TextInputType.numberWithOptions(),
                  style: TextStyle(color: whiteColor, fontFamily: semibold),
                  cursorColor: whiteColor,
                  decoration: InputDecoration(
                    label: SemiBoldText(text: "Product Quantity"),
                    hintText: "Total number of items",
                    hintStyle: TextStyle(color: lightGrey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: whiteColor, width: 1.5),
                    ),
                  ),
                ),
                10.heightBox,

                // Dropdowns
                productDropdown(
                  "Choose category",
                  controller.categoriesList,
                  controller.categoryValue,
                  controller,
                ),
                10.heightBox,
                productDropdown(
                  "Choose subcategory",
                  controller.subCategoriesList,
                  controller.subcategoryValue,
                  controller,
                ),

                // Images
                Divider(color: Colors.black),
                SemiBoldText(text: "Choose Product Images"),
                5.heightBox,
                SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Obx(
                    () => Row(
                      children: List.generate(5, (index) {
                        return controller.productImagesList[index] != null
                            ? Stack(
                              children: [
                                Image.file(
                                      controller.productImagesList[index]!,
                                      width: 100,
                                      height: 100,
                                      fit: BoxFit.fill,
                                    ).box
                                    .margin(EdgeInsets.symmetric(horizontal: 5))
                                    .clip(Clip.antiAlias)
                                    .customRounded(
                                      BorderRadius.all(Radius.circular(12.5)),
                                    )
                                    .make(),
                                Positioned(
                                  right: 2,
                                  top: 2,
                                  child: Icon(
                                    Icons.close,
                                    color: whiteColor,
                                  ).onTap(() {
                                    controller.productImagesList[index] = null;
                                  }),
                                ),
                              ],
                            )
                            : productImages(
                              label: "${index + 1}",
                              onTap: () {
                                controller.pickImages(index, context);
                              },
                            );
                      }),
                    ),
                  ),
                ),
                5.heightBox,
                Align(
                  alignment: Alignment.centerRight,
                  child: RegularText(
                    text: "1st image will be your product display image",
                  ),
                ),
                Divider(color: Colors.black),

                // Color selection
                10.heightBox,
                BoldText(text: "Choose Product Colors", textSize: 17.5),
                10.heightBox,
                Obx(
                  () => Wrap(
                    spacing: 4.2,
                    runSpacing: 4.2,
                    children: List.generate(
                      controller.fixedColors.length,
                      (index) => Stack(
                        alignment: Alignment.center,
                        children: [
                          VxBox()
                              .color(controller.fixedColors[index])
                              .roundedFull
                              .size(40, 40)
                              .make()
                              .onTap(() {
                                controller.selectedColorIndex.value = index;
                              }),
                          controller.selectedColorIndex.value == index
                              ? Icon(Icons.done, color: whiteColor)
                              : SizedBox(),
                        ],
                      ),
                    ),
                  ),
                ),
                10.heightBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
