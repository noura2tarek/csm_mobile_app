// This model handles Get all knowledge base data and search knowledge api
import 'package:csm_app/data/models/attachment_model.dart';

class KnowledgeModel {
  String? status;
  int? length;
  String? message;
  List<KnowledgeData>? data;

  KnowledgeModel({status, length, message, data});

  KnowledgeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <KnowledgeData>[];
      json['data'].forEach((v) {
        data!.add(KnowledgeData.fromJson(v));
      });
    }
  }
}

class KnowledgeData {
  String? id;
  String? guiId;
  String? createdFrom;
  String? knowledgeType;
  List<AttachmentData>? attachment;
  List<String>? keywords;
  String? question;
  String? answer;
  String? technicalIssues;
  String? problem;
  String? resolution;
  String? cause;
  String? error;
  String? rootCause;
  String? technicalNotes;
  String? workAroundFix;

  KnowledgeData({
    this.id,
    this.guiId,
    this.knowledgeType,
    this.createdFrom,
    this.problem,
    this.resolution,
    this.cause,
    this.question,
    this.answer,
    this.technicalIssues,
    this.error,
    this.rootCause,
    this.technicalNotes,
    this.workAroundFix,
    this.attachment,
    this.keywords,
  });

  KnowledgeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    guiId = json['gui_id'];
    createdFrom = json['createdFrom'];
    if (json['attachment'] != null) {
      attachment = <AttachmentData>[];
      json['attachment'].forEach((v) {
        attachment!.add(AttachmentData.fromJson(v));
      });
    }
    keywords = json['keywords'].cast<String>();
    question = json['question'];
    answer = json['answer'];
    technicalIssues = json['technical_issues'];
    knowledgeType = json['knowledgeType'];
    problem = json['problem'];
    resolution = json['resolution'];
    cause = json['cause'];
    error = json['error'];
    rootCause = json['root_cause'];
    technicalNotes = json['technical_notes'];
    workAroundFix = json['work_around_fix'];
  }
}

class Attachment {
  String? attachment;

  Attachment({this.attachment});

  Attachment.fromJson(Map<String, dynamic> json) {
    attachment = json['attachment'];
  }
}
