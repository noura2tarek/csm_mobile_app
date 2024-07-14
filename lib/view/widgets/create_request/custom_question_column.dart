import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';
import '../quick_ticket/custom_drop_down_button.dart';

class CustomQuestionColumn extends StatefulWidget {
  CustomQuestionColumn({
    super.key,
    required this.questionText,
    required this.answerOptions,
    required this.aValue,
  });

  final String questionText;

  final List<String> answerOptions;

  String aValue;

  @override
  State<CustomQuestionColumn> createState() => _CustomQuestionColumnState();
}

class _CustomQuestionColumnState extends State<CustomQuestionColumn> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
          child: Text(
            widget.questionText,
            style: AppStyles.poppinsRegularStyle16(),
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 18.0),
          child: SizedBox(
            width: double.infinity,
            child: CustomDropDownButton(
              value: widget.aValue,
              options: widget.answerOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    widget.aValue = value;
                  });
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
