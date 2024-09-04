class ContactModel {
  String? status;
  String? message;
  ContactData? data;

  ContactModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? ContactData.fromJson(json['data']) : null;
  }
}

class ContactData {
  String? id;
  String? email;
  String? phone;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  ContactData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    phone = json['phone'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
