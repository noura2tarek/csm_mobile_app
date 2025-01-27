class RequestResponseModel {
  String? status;
  String? message;
  Data? data;

  RequestResponseModel({this.status, this.message, this.data});

  factory RequestResponseModel.fromJson(Map<String, dynamic> json) {
    return RequestResponseModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }
}

class Data {
  String? requestNumber;
  int? expectedTime; // in minutes

  Data({this.requestNumber, this.expectedTime});

  Data.fromJson(Map<String, dynamic> json) {
    requestNumber = json['requestNumber'];
    expectedTime = json['expectedTime'];
  }
}
