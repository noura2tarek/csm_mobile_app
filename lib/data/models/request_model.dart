class RequestModel {
  String? status;
  String? message;
  Data? data;

  RequestModel({status, message, data});

  RequestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  String? requestNumber;
  int? expectedTime;

  Data({requestNumber, expectedTime});

  Data.fromJson(Map<String, dynamic> json) {
    requestNumber = json['requestNumber'];
    expectedTime = json['expectedTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['requestNumber'] = requestNumber;
    data['expectedTime'] = expectedTime;
    return data;
  }
}
