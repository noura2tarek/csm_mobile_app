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
  String? lastName;
  String? middleName;
  String? fullName;
  String? image;
  String? email;
  String? mobileNumber;
  String? hrId;
  int? supportUser; // bool is support (1) or not (0)
  int? alternativeApprover;
  int? manager; // bool is manager (1) or not (0)
  String? managerLoginId;
  String? companyName;
  late String companyId;

  UserData.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    fullName = json['fullName'];
    image = json['image'];
    email = json['email'];
    mobileNumber = json['mobileNumber'];
    hrId = json['hrId'];
    supportUser = json['supportUser'];
    alternativeApprover = json['alternativeApprover'];
    manager = json['manager'];
    managerLoginId = json['managerLoginId'];
    companyName = json['companyName'];
    companyId = json['companyId'];
  }
}
