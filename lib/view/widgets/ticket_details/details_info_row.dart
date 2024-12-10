import 'package:flutter/material.dart';
import 'details_custom_text.dart';

class DetailsInfoRow extends StatelessWidget {
  const DetailsInfoRow(
      {super.key,
      required this.text1,
      required this.text2,
      required this.text3,
      required this.text4,
      required this.text5,
      required this.text6,
      required this.text7,
      required this.text8});

  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final String text5;
  final String text6;
  final String text7;
  final String text8;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // first column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailsCustomText(text: text1),
              DetailsCustomText(text: text2),
              DetailsCustomText(text: text3),
              DetailsCustomText(text: text4),
            ],
          ),
        ),
        const SizedBox(
          width: 5.0,
        ),
        // second column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailsCustomText(
                text: text5,
              ),
              DetailsCustomText(
                text: text6,
              ),
              DetailsCustomText(
                text: text7,
              ),
              DetailsCustomText(
                text: text8,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
