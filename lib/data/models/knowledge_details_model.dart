import 'knowledge_model.dart';

class KnowledgeDetailsModel {
  String? status;
  String? message;
  KnowledgeData? data;

  KnowledgeDetailsModel({this.status, this.message, this.data});

  KnowledgeDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? KnowledgeData.fromJson(json['data']) : null;
  }
}
