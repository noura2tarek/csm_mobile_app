//-- Digital Sub Catalog Category Model --//
class DigitalSubCategoryModel {
  late String status;
  int? length;
  String? message;
  List<SubCatData>? data;

  DigitalSubCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <SubCatData>[];
      json['data'].forEach((v) {
        data!.add(SubCatData.fromJson(v));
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

// -- Digital Catalog Category - SubCatData Model ---//
class SubCatData {
  String? id;
  String? digitalCategoryId;
  String? subCategoryName;
  late String createdBy;
  String? lastModifiedBy;
  int? isActive; //bool
  int? isDeleted; //bool
  String? updatedAt;
  String? createdAt;

  SubCatData(
      {this.id,
      this.subCategoryName,
      required this.createdBy,
      this.lastModifiedBy,
      this.isActive,
      this.isDeleted,
      this.createdAt,
      this.updatedAt});

  SubCatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    digitalCategoryId = json['digitalCategoryId'];
    subCategoryName = json['subCategoryName'];
    ;
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['digitalCategoryId'] = digitalCategoryId;
    data['subCategoryName'] = subCategoryName;
    data['created_by'] = createdBy;
    data['last_modified_by'] = lastModifiedBy;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
