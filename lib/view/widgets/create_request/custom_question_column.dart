import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/auth/custom_form_field.dart';
import 'package:flutter/material.dart';

class CustomQuestionColumn extends StatelessWidget {
  const CustomQuestionColumn({
    super.key,
    this.questionModel,
    this.startPadding = 18.0,
    required this.questionText,
    required this.answerController,
  });

  final double startPadding;
  final QuestionModel? questionModel;
  final String questionText;
  final TextEditingController answerController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: startPadding, top: 20.0),
          child: Text(
            questionText,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 18.0, start: 18.0),
          child: CustomFormField(
            controller: answerController,
            keyboardType: TextInputType.text,
            hintText: "Write your answer..",
            validatorMethod: (String? v) {
              if (v!.isEmpty) {
                return "please answer the question";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
