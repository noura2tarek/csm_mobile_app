class ContactModel {
  String? status;
  String? message;
  Data? data;

  ContactModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<ContactResult>? result;

  Data.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      result = <ContactResult>[];
      json['result'].forEach((v) {
        result!.add(ContactResult.fromJson(v));
      });
    }
  }
}

class ContactResult {
  String? id;
  String? email;
  String? phone;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  ContactResult.fromJson(Map<String, dynamic> json) {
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
