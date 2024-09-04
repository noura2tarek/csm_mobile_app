class TermsAndPLModel {
  String? status;
  String? message;
  Data? data;

  TermsAndPLModel({this.status, this.message, this.data});

  TermsAndPLModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? id;
  String? content;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.content,
        this.createdBy,
        this.lastModifiedBy,
        this.isActive,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
