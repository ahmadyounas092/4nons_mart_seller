import 'dart:convert';

/// Converts a JSON string into a CategoryModel object
CategoryModel categoryModelFromJson(String str) =>
    CategoryModel.fromJson(json.decode(str));

/// Converts a CategoryModel object into a JSON string
String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

/// The main model class that holds a list of categories
class CategoryModel {
  List<Category> categories;

  CategoryModel({
    required this.categories,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    categories: List<Category>.from(
      json["categories"].map((x) => Category.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
  };
}

/// Represents a single category with a name and a list of subcategories
class Category {
  String name;
  List<String> subcategories;

  Category({
    required this.name,
    required this.subcategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    name: json["name"],
    subcategories:
    List<String>.from(json["subcategories"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "subcategories": List<dynamic>.from(subcategories.map((x) => x)),
  };
}
