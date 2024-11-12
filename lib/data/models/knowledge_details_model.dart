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

// class KnowledgeDetailsData {
//   String? id;
//   String? guiId;
//   String? seenBy;
//   String? companyName;
//   String? organizationName;
//   String? supportGroupName;
//   String? assigneeName;
//   String? author;
//   String? serviceName;
//   String? productCategoryName;
//   String? operationalCategoryName;
//   String? createdBy;
//   String? createdFrom;
//   List<Attachment>? attachment;
//   String? problem;
//   String? resolution;
//   String? cause;
//   String? question;
//   String? answer;
//   String? technicalIssues;
//   String? error;
//   String? rootCause;
//   String? technicalNotes;
//   String? workAroundFix;
//   String? knowledgeType;
//
//   KnowledgeDetailsData.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     guiId = json['gui_id'];
//     seenBy = json['seen_by'];
//     companyName = json['company_name'];
//     organizationName = json['organization_name'];
//     supportGroupName = json['support_group_name'];
//     assigneeName = json['assignee_name'];
//     author = json['author'];
//     serviceName = json['service_name'];
//     productCategoryName = json['product_category_name'];
//     operationalCategoryName = json['operational_category_name'];
//     createdBy = json['created_by'];
//     createdFrom = json['createdFrom'];
//     if (json['attachment'] != null) {
//       attachment = <Attachment>[];
//       json['attachment'].forEach((v) {
//         attachment!.add(Attachment.fromJson(v));
//       });
//     }
//     problem = json['problem'];
//     resolution = json['resolution'];
//     cause = json['cause'];
//     knowledgeType = json['knowledgeType'];
//     question = json['question'];
//     answer = json['answer'];
//     technicalIssues = json['technical_issues'];
//     error = json['error'];
//     rootCause = json['root_cause'];
//     technicalNotes = json['technical_notes'];
//     workAroundFix = json['work_around_fix'];
//   }
// }
// class Attachment {
//   String? attachment;
//
//   Attachment({this.attachment});
//
//   Attachment.fromJson(Map<String, dynamic> json) {
//     attachment = json['attachment'];
//   }
// }
