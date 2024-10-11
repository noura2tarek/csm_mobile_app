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

  ContactData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    phone = json['phone'];
  }
}
