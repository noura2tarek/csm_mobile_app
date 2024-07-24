class CustomerInfoModel {
  String? status;
  String? message;
  UserData? data;

  CustomerInfoModel({this.status, this.message, this.data});

  CustomerInfoModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> mapData = <String, dynamic>{};
    mapData['status'] = status;
    mapData['message'] = message;
    if (data != null) {
      mapData['data'] = data!.toJson();
    }
    return mapData;
  }
}

class UserData {
  String? firstName;
  String? lastName;
  String? middleName;
  String? fullName;
  String? image;
  late String loginId;
  String? email;
  String? mobileNumber;
  String? hrId;
  String? jobTitle;
  int? supportUser;
  int? alternativeApprover;
  int? currentBalance;
  String? facebook;
  String? linkedIn;
  int? manager;
  String? managerLoginId;
  String? companyName;

  UserData(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.fullName,
      this.image,
      required this.loginId,
      this.email,
      this.mobileNumber,
      this.hrId,
      this.jobTitle,
      this.supportUser,
      this.alternativeApprover,
      this.currentBalance,
      this.facebook,
      this.linkedIn,
      this.manager,
      this.managerLoginId,
      this.companyName});

  UserData.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    fullName = json['fullName'];
    image = json['image'];
    loginId = json['loginId'];
    email = json['email'];
    mobileNumber = json['mobileNumber'];
    hrId = json['hrId'];
    jobTitle = json['jobTitle'];
    supportUser = json['supportUser'];
    alternativeApprover = json['alternativeApprover'];
    currentBalance = json['currentBalance'];
    facebook = json['facebook'];
    linkedIn = json['linkedIn'];
    manager = json['manager'];
    managerLoginId = json['managerLoginId'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['middleName'] = this.middleName;
    data['fullName'] = this.fullName;
    data['image'] = this.image;
    data['loginId'] = this.loginId;
    data['email'] = this.email;
    data['mobileNumber'] = this.mobileNumber;
    data['hrId'] = this.hrId;
    data['jobTitle'] = this.jobTitle;
    data['supportUser'] = this.supportUser;
    data['alternativeApprover'] = this.alternativeApprover;
    data['currentBalance'] = this.currentBalance;
    data['facebook'] = this.facebook;
    data['linkedIn'] = this.linkedIn;
    data['manager'] = this.manager;
    data['managerLoginId'] = this.managerLoginId;
    data['companyName'] = this.companyName;
    return data;
  }
}
