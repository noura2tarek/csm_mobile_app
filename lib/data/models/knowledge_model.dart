// This model handles Get all knowledge base data and search knowledge api
class KnowledgeModel {
  String? status;
  int? length;
  String? message;
  List<KnowledgeData>? data;

  KnowledgeModel({this.status, this.length, this.message, this.data});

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
  String? companyName;
  String? author;
  String? serviceName;
  String? createdBy;
  String? createdFrom;
  List<Attachment>? attachment;
  String? problem;
  String? resolution;
  String? cause;
  String? knowledgeType;
  String? question;
  String? answer;
  String? technicalIssues;
  String? error;
  String? rootCause;
  String? technicalNotes;
  String? workAroundFix;

  KnowledgeData({
    this.id,
    this.guiId,
    this.createdFrom,
    this.problem,
    this.resolution,
    this.knowledgeType,
    this.question,
    this.answer,
    this.error,
    this.rootCause,
    this.attachment,
  });

  KnowledgeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    guiId = json['gui_id'];
    companyName = json['company_name'];
    author = json['author'];
    serviceName = json['service_name'];
    createdBy = json['created_by'];
    createdFrom = json['createdFrom'];
    if (json['attachment'] != null) {
      attachment = <Attachment>[];
      json['attachment'].forEach((v) {
        attachment!.add(Attachment.fromJson(v));
      });
    }
    problem = json['problem'];
    resolution = json['resolution'];
    cause = json['cause'];
    knowledgeType = json['knowledgeType'];
    question = json['question'];
    answer = json['answer'];
    technicalIssues = json['technical_issues'];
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
