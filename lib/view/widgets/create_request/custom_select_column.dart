import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';
import '../quick_ticket/custom_drop_down_button.dart';

class CustomSelectColumn extends StatelessWidget {
  CustomSelectColumn({
    super.key,
    required this.questionText,
    required this.answerOptions,
    required this.aValue,
    this.textStyle = AppStyles.poppinsRegularStyle16Bk,
    this.startPadding = 18.0,
    required this.dropDownFunction,
  });

  final String questionText;
  final TextStyle textStyle;

  final List<String> answerOptions;
  final double startPadding;
  final void Function(String?)? dropDownFunction;
  String aValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: startPadding, top: 20.0),
          child: Text(
            questionText,
            style: textStyle,
          ),
        ),
        const SizedBox(
          height: 10.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 18.0),
          child: CustomDropDownButton(
            horizontalPadding: startPadding,
            width: double.infinity,
            value: aValue,
            options: answerOptions,
            onChanged: dropDownFunction,
          ),
        ),
      ],
    );
  }
}
