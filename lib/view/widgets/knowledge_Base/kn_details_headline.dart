import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class KnDetailsHeadline extends StatelessWidget {
  const KnDetailsHeadline(
      {super.key,
      required this.text,
      this.textColor = AppColors.black,
      this.fontSize = 16.0});

  final String text;
  final Color textColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: textColor,
            fontWeight: FontWeight.w500,
            fontSize: fontSize,
          ),
    );
  }
}
