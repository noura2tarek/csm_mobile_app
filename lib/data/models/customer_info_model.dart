//user/me --> response model
class CustomerInfoModel {
  late String status;
  late String message;
  UserData? data;

  CustomerInfoModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = (json['data'] != null) ? UserData.fromJson(json['data']) : null;
  }
}

class UserData {
  String? firstName;
  String? fullName;
  String? image;
  String? email;
  String? mobileNumber;
  int? supportUser; // bool is support (1) or not (0)
  int? alternativeApprover;
  int? manager; // bool is manager (1) or not (0)
  String? companyName;
  late String companyId;

  UserData.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    fullName = json['fullName'];
    image = json['image'];
    email = json['email'];
    mobileNumber = json['mobileNumber'];
    supportUser = json['supportUser'];
    alternativeApprover = json['alternativeApprover'];
    manager = json['manager'];
    companyName = json['companyName'];
    companyId = json['companyId'];
  }
}
