//-- Question Model --//
import 'package:flutter/cupertino.dart';

class QuestionModel {
  String questionText;
  TextEditingController answerController = TextEditingController();

  QuestionModel({required this.questionText,required this.answerController});
}
