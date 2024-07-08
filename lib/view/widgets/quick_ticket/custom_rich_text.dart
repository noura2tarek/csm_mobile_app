import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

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
            style: AppStyles.poppinsRegularStyle16(),
          ),
        ],
      ),
    );
  }
}
