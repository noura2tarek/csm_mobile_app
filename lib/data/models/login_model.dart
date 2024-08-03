class LoginModel {
  late String status;
  late String message;
  UserData? data;

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }
}

class UserData {
  late String token;

  UserData.fromJson(Map<String, dynamic> json) {
    token = json['token'];
  }
}
