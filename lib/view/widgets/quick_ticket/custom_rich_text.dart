import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomRichText extends StatelessWidget {
  const CustomRichText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "*",
            style: TextStyle(color: AppColors.redColor),
          ),
          TextSpan(
            text: text,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0),
          ),
        ],
      ),
    );
  }
}
