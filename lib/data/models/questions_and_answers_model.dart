// -- Item Questions and answers Model to handle item questions and answers API --//
// Item Questions and answers of certain request.
// This data will exist in approval details page.
class QuestionsAndAnswersModel {
  String? status;
  int? length;
  String? message;
  List<QuestionDetailsData>? data;

  QuestionsAndAnswersModel({this.status, this.length, this.message, this.data});

  QuestionsAndAnswersModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    length = json['length'];
    message = json['message'];
    if (json['data'] != null) {
      data = <QuestionDetailsData>[];
      json['data'].forEach((v) {
        data!.add(QuestionDetailsData.fromJson(v));
      });
    }
  }
}

class QuestionDetailsData {
  String? id;
  String? question;
  String? answer;

  QuestionDetailsData({this.id, this.question, this.answer});

  QuestionDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    answer = json['answer'];
  }
}
