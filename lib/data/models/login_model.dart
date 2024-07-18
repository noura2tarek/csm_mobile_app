class LoginModel {
  late dynamic status;  //string
  dynamic message;   //string
  UserData? data;

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }
}

class UserData {
  dynamic token;  //string

  UserData.fromJson(Map<String, dynamic> json) {
    token = json['token'];
  }
}