class RequestModel {
  String? status;
  String? message;
  RequestData? data;

  RequestModel({status, message, data});

  RequestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? RequestData.fromJson(json['data']) : null;
  }
}

class RequestData {
  String? requestNumber;
  int? expectedTime;

  RequestData({requestNumber, expectedTime});

  RequestData.fromJson(Map<String, dynamic> json) {
    requestNumber = json['requestNumber'];
    expectedTime = json['expectedTime'];
  }
}
