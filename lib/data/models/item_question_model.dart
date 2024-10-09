// -- Item Question Model to handle item questions data API --//
// questions only //
class ItemQuestionModel {
  late String status;
  int? length;
  late String message;
  List<QuestionData>? data;

  ItemQuestionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <QuestionData>[];
      json['data'].forEach((v) {
        data!.add(QuestionData.fromJson(v));
      });
    }
  }
}

class QuestionData {
  late String id;
  String? question;

  QuestionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
  }
}
