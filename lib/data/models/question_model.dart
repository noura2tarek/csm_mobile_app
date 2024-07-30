//-- Question Model --//
// model which add request Api need
class QuestionModel {
  String questionId;
  String answer;

  QuestionModel({required this.questionId, required this.answer});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['questionId'] = questionId;
    data['answer'] = answer;

    return data;
  }
}
