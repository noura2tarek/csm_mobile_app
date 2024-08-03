// -- Item Question Model to handle item questions API --//
class ItemQuestionModel {
  late String status;
  int? length;
  late String message;
  List<QuestionData>? data;

  ItemQuestionModel(
      {required this.status, this.length, required this.message, this.data});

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

  QuestionData({required this.id, this.question});

  QuestionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
  }
}
