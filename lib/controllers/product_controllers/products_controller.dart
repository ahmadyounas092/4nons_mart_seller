import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';

// Removed flutter/foundation import to avoid Category conflict
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

// Alias the category_model import to avoid conflict with Flutter's Category
import 'package:sellerside_mart_app/models/categories_model/category_model.dart'
    as custom_model;

class ProductsController extends GetxController {
  RxBool isLoading = false.obs;

  // Global key for the texteditingcontrollers

  final formKey = GlobalKey<FormState>();

  // text editing controllers for the fields

  final productNameController = TextEditingController();
  final productDescriptionController = TextEditingController();
  final productPriceController = TextEditingController();
  final productQuantityController = TextEditingController();
  final productRatingController = TextEditingController();

  // lists for the categories and for the subcategories
  RxList<String> categoriesList = <String>[].obs;
  RxList<String> subCategoriesList = <String>[].obs;
  List<custom_model.Category> category = <custom_model.Category>[];

  // list for the images
  RxList<File?> productImagesList =
      List<File?>.generate(5, (index) => null).obs;

  // list for images to upload
  List productImagesLinks = [];

  // list for all the colors

  final List fixedColors = [
    ...Colors.primaries,
    Colors.black,
    Colors.white,
    Colors.grey,
  ];

  // variables

  RxString categoryValue = "".obs;
  RxString subcategoryValue = "".obs;
  RxInt selectedColorIndex = 0.obs;

  @override
  void onClose() {
    // Clear all data when controller is disposed
    clearProductForm();
    categoriesList.clear();
    subCategoriesList.clear();
    category.clear();
    productImagesLinks.clear();
    for (int i = 0; i < productImagesList.length; i++) {
      productImagesList[i] = null;
    }
    super.onClose();
  }

  Future<void> getCategories() async {
    var data = await rootBundle.loadString("lib/services/category_model.json");
    var cat = custom_model.categoryModelFromJson(data);
    category = cat.categories;
  }

  void populatedCategoryList() {
    categoriesList.clear();
    for (var item in category) {
      categoriesList.add(item.name);
    }
  }

  void populatedSubcategoryList(String cat) {
    subCategoriesList.clear();
    var data = category.where((element) => element.name == cat).toList();
    for (var i = 0; i < data.first.subcategories.length; i++) {
      subCategoriesList.add(data.first.subcategories[i]);
    }
  }

  Future<void> pickImages(int index, BuildContext context) async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );
      if (picked == null) return;

      if (context.mounted) {
        productImagesList[index] = File(picked.path);
      }
    } catch (e) {
      if (context.mounted) {
        VxToast.show(context, msg: e.toString());
      }
    }
  }

  Future<void> uploadImages() async {
    productImagesLinks.clear();
    for (var items in productImagesList) {
      if (items != null) {
        var filename = basename(items.path);
        var destination = "images/vendors/${currentUser!.uid}/$filename";
        Reference ref = FirebaseStorage.instance.ref().child(destination);
        await ref.putFile(items);
        var dl = await ref.getDownloadURL();
        productImagesLinks.add(dl);
      }
    }
  }

  Future<void> uploadProduct() async {
    isLoading.value = true;
    await uploadImages();
    var store = firestore.collection(productsCollection).doc();
    await store.set(({
      "is_featured": false,
      "p_category": categoryValue.value,
      "p_subcategory": subcategoryValue.value,
      "p_colors": fixedColors[selectedColorIndex.value].value,
      "p_desc": productDescriptionController.text,
      "p_imgs": FieldValue.arrayUnion(productImagesLinks),
      "p_wishlist": FieldValue.arrayUnion([]),
      "p_name": productNameController.text,
      "p_price": productPriceController.text,
      "p_quantity": productQuantityController.text,
      "p_seller": Get.find<DashboardController>().userName.value,
      "p_rating": productRatingController.text,
      "vendor_id": currentUser!.uid,
      "featured_id": "",
    }));
    isLoading.value = false;
    Get.snackbar(
      "Uploaded",
      "Product uploaded successfully",
      colorText: whiteColor,
      backgroundColor: Colors.blue,
    );
  }

  void clearProductForm() {
    productNameController.clear();
    productDescriptionController.clear();
    productPriceController.clear();
    productRatingController.clear();
    productQuantityController.clear();

    categoryValue.value = '';
    subcategoryValue.value = '';
    subCategoriesList.clear();

    selectedColorIndex.value = -1;

    for (int i = 0; i < productImagesList.length; i++) {
      productImagesList[i] = null;
    }

    update(); // Refresh UI if needed
  }

  Future<void> addFeatured(docId) async {
    await firestore.collection(productsCollection).doc(docId).set({
      "featured_id": currentUser!.uid,
      "is_featured": true,
    }, SetOptions(merge: true));
  }

  Future<void> removeFeatured(docId) async {
    await firestore.collection(productsCollection).doc(docId).set({
      "featured_id": "",
      "is_featured": false,
    }, SetOptions(merge: true));
  }

  Future<void> removeProduct(docId) async {
    await firestore.collection(productsCollection).doc(docId).delete();
  }

  // Future<void> editProduct(String docId) async {
  //   isLoading.value = true;
  //
  //   // Upload any new images selected and update the links list
  //   await uploadImages();
  //
  //   // Prepare updated product data
  //   final updatedData = {
  //     "p_category": categoryValue.value,
  //     "p_subcategory": subcategoryValue.value,
  //     "p_colors": fixedColors[selectedColorIndex.value].value,
  //     "p_desc": productDescriptionController.text,
  //     "p_imgs": FieldValue.arrayUnion(productImagesLinks),
  //     "p_name": productNameController.text,
  //     "p_price": productPriceController.text,
  //     "p_quantity": productQuantityController.text,
  //     "p_rating": productRatingController.text,
  //   };
  //
  //   // Update the product document with merge true to keep existing fields
  //   await firestore
  //       .collection(productsCollection)
  //       .doc(docId)
  //       .set(updatedData, SetOptions(merge: true));
  //
  //   isLoading.value = false;
  //   Get.snackbar(
  //     "Updated",
  //     "Product updated successfully",
  //     colorText: whiteColor,
  //     backgroundColor: Colors.green,
  //   );
  // }
  //
  // Future<void> loadProductData(String docId) async {
  //   try {
  //     final doc =
  //         await FirebaseFirestore.instance
  //             .collection('products')
  //             .doc(docId)
  //             .get();
  //
  //     if (doc.exists) {
  //       final data = doc.data()!;
  //
  //       productNameController.text = data['p_name'] ?? '';
  //       productDescriptionController.text = data['p_description'] ?? '';
  //       productPriceController.text = data['p_price'].toString();
  //       productQuantityController.text = data['p_quantity'].toString();
  //       productRatingController.text = data['p_rating'].toString();
  //
  //       categoryValue.value = data['p_category'] ?? '';
  //       subcategoryValue.value = data['p_subcategory'] ?? '';
  //
  //       // Find color index by matching stored color with your fixedColors list (assuming p_color is stored)
  //       final color = Color(int.parse(data['p_color'] ?? '0xFF000000'));
  //       final colorIndex = fixedColors.indexWhere(
  //         (c) => c.value == color.value,
  //       );
  //       selectedColorIndex.value = colorIndex >= 0 ? colorIndex : -1;
  //
  //       // For images - you need to handle them as per your app logic (URLs or files)
  //
  //       // Add any other reactive variables you want to set here
  //     }
  //   } catch (e) {
  //     print("Error loading product data: $e");
  //   }
  // }
}
