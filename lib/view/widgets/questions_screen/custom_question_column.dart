import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/auth/custom_form_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomQuestionColumn extends StatelessWidget {
  const CustomQuestionColumn({
    super.key,
    this.questionModel,
    this.startPadding = 18.0,
    required this.questionText,
    required this.answerController,
    this.onFieldSubmitted,
  });

  final double startPadding;
  final QuestionModel? questionModel;
  final String questionText;
  final TextEditingController answerController;

  final void Function(String)? onFieldSubmitted;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // change if response language changed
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
            onFieldSubmitted: onFieldSubmitted,
            controller: answerController,
            keyboardType: TextInputType.text,
            hintText: '103'.tr,
            validatorMethod: (String? v) {
              if (v!.trim().isEmpty) {
                return '104'.tr;
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
