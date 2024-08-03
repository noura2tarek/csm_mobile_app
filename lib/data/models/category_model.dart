class DigitalCategoryModel {
  late String status;
  int? length;
  late String message;
  List<CategoryData>? data;

  DigitalCategoryModel(
      {required this.status, this.length, required this.message, this.data});

  DigitalCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CategoryData>[];
      json['data'].forEach((v) {
        data!.add(CategoryData.fromJson(v));
      });
    }
  }
}

class CategoryData {
  String? id;
  String? categoryName;
  String? categoryIcon;

  // add category icon

  late List<SubCategories> subCategories;

  CategoryData(
      {this.id,
      this.categoryName,
      required this.subCategories,
      this.categoryIcon});

  CategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['categoryName'];
    categoryIcon = json['categoryIcon'];
    if (json['subCategories'] != null) {
      subCategories = <SubCategories>[];
      json['subCategories'].forEach((v) {
        subCategories.add(SubCategories.fromJson(v));
      });
    }
  }
}

class SubCategories {
  String? id;
  String? subCategoryName;

  SubCategories({this.id, this.subCategoryName});

  SubCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subCategoryName = json['subCategoryName'];
  }
}
