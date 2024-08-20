class TermsAndPLModel {
  String? status;
  String? message;
  Data? data;

  TermsAndPLModel({this.status, this.message, this.data});

  TermsAndPLModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<Result>? result;

  Data({this.result});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(Result.fromJson(v));
      });
    }
  }
}

class Result {
  late String id;
  String? version;
  String? content;
  String? createdBy;
  String? lastModifiedBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  Result(
      {required this.id,
      this.version,
      this.content,
      this.createdBy,
      this.lastModifiedBy,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    version = json['version'];
    content = json['content'];
    createdBy = json['created_by'];
    lastModifiedBy = json['last_modified_by'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
