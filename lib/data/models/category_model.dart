 //-- Digital Catalog Category Model --//
 //-- Categories with its SubCategories --////
class DigitalCategoryModel {
  late String status;
  int? length;
  String? message;
  List<Data>? data;

  DigitalCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['length'] = length;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
// -- Digital Catalog Category - Data Model ---//
class Data {
  String? id;
  String? categoryName;
  String? categoryIcon; // ?
  List<SubCatModel>? subCategories;

  Data(
      {this.id,
        this.categoryName,
        this.categoryIcon,
        this.subCategories,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['categoryName'];
    categoryIcon = json['categoryIcon'];
    if (json['subCategories'] != null) {
      subCategories = <SubCatModel>[];
      json['subCategories'].forEach((v) {
        subCategories!.add(SubCatModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['categoryName'] = categoryName;
    data['categoryIcon'] = categoryIcon;

    return data;
  }
}
// Sub Category Model //
class SubCatModel{
  late String id;
  late String subCategoryName;

  SubCatModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subCategoryName = json['subCategoryName'];
  }

}

// class DigitalCategoryModel {
//   late String status;
//   int? length;
//   String? message;
//   List<Data>? data;
//
//   DigitalCategoryModel.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     length = json['length'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(Data.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['status'] = status;
//     data['length'] = length;
//     data['message'] = message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
// // -- Digital Catalog Category - Data Model ---//
// class Data {
//   String? id;
//   String? categoryName;
//   String? categoryIcon;
//   String? status;
//   String? companyId;
//   String? productCategory;
//   String? operationalCategory;
//   dynamic createdBy;
//   dynamic lastModifiedBy;
//   int? isActive; //bool
//   int? isDeleted; //bool
//   String? updatedAt;
//   String? createdAt;
//
//   Data(
//       {this.id,
//       this.categoryName,
//       this.categoryIcon,
//       this.status,
//       this.companyId,
//       this.productCategory,
//       this.operationalCategory,
//       this.createdBy,
//       this.lastModifiedBy,
//       this.isActive,
//       this.isDeleted,
//       this.updatedAt,
//       this.createdAt});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     categoryName = json['categoryName'];
//     categoryIcon = json['categoryIcon'];
//     status = json['status'];
//     companyId = json['companyId'];
//     productCategory = json['productCategory'];
//     operationalCategory = json['operationalCategory'];
//     createdBy = json['created_by'];
//     lastModifiedBy = json['last_modified_by'];
//     isActive = json['is_active'];
//     isDeleted = json['is_deleted'];
//     updatedAt = json['updated_at'];
//     createdAt = json['created_at'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['id'] = id;
//     data['categoryName'] = categoryName;
//     data['categoryIcon'] = categoryIcon;
//     data['status'] = status;
//     data['companyId'] = companyId;
//     data['productCategory'] = productCategory;
//     data['operationalCategory'] = operationalCategory;
//     data['created_by'] = createdBy;
//     data['last_modified_by'] = lastModifiedBy;
//     data['is_active'] = isActive;
//     data['is_deleted'] = isDeleted;
//     data['updated_at'] = updatedAt;
//     data['created_at'] = createdAt;
//     return data;
//   }
// }
