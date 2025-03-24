import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/auth/custom_form_field.dart';
import 'package:csm_app/view/widgets/create_ticket/create_request/custom_date_selector.dart';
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
    this.enabled,
    this.height = 54.0,
    this.fontSize = 16.0,
  });

  final double startPadding;
  final QuestionModel? questionModel;
  final String questionText;
  final bool? enabled;
  final double height;
  final double fontSize;
  final TextEditingController answerController;

  final void Function(String)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsetsDirectional.only(start: startPadding, end: startPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // change if response language changed
          // Question text
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 20.0),
            child: Text(
              questionText,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontSize: fontSize),
            ),
          ),
          const SizedBox(
            height: 12.0,
          ),
          // Answer text form field
          (questionText.contains('date'))
              ? CustomDatePicker(
                  horizontalPadding: 0.0,
                  height: height,
                  enabled: enabled,
                  controller: answerController,
                )
              : CustomFormField(
                  height: height,
                  enabled: enabled,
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
        ],
      ),
    );
  }
}
