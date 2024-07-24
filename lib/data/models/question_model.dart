//-- Question Model --//
class QuestionModel {
  late String questionId;
  String? answer;


  QuestionModel.fromJson(Map<String, dynamic> json) {
    questionId = json['questionId'];
    answer = json['answer'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['questionId'] = questionId;
    data['answer'] = answer;
    return data;
  }
}
