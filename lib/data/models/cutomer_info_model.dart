//user/me --> response model
class CustomerInfoModel {
  late String status;
  late String message;
  UserData? data;

  CustomerInfoModel({status, message, data});

  CustomerInfoModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = (json['data'] != null) ? UserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> mapData = <String, dynamic>{};
    mapData['status'] = status;
    mapData['message'] = message;
    if(data != null){
      mapData['data'] = data?.toJson();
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
  int? manager; // bool is manager or not
  String? managerLoginId;
  String? companyName;
  late String companyId;

  UserData({
    firstName,
    lastName,
    middleName,
    fullName,
    image,
    required loginId,
    email,
    mobileNumber,
    hrId,
    jobTitle,
    supportUser,
    alternativeApprover,
    currentBalance,
    facebook,
    linkedIn,
    manager,
    managerLoginId,
    companyName,
    companyId,
  });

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
    companyId = json['companyId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['middleName'] = middleName;
    data['fullName'] = fullName;
    data['image'] = image;
    data['loginId'] = loginId;
    data['email'] = email;
    data['mobileNumber'] = mobileNumber;
    data['hrId'] = hrId;
    data['jobTitle'] = jobTitle;
    data['supportUser'] = supportUser;
    data['alternativeApprover'] = alternativeApprover;
    data['currentBalance'] = currentBalance;
    data['facebook'] = facebook;
    data['linkedIn'] = linkedIn;
    data['manager'] = manager;
    data['managerLoginId'] = managerLoginId;
    data['companyName'] = companyName;
    data['companyId'] = companyId;
    return data;
  }
}
