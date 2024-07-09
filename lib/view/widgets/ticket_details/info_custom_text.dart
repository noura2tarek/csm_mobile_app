import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class InfoCustomText extends StatelessWidget {
  const InfoCustomText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsetsDirectional.only(start: 23.0),
      child: Text(
        text,
        style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
      ),
    );
  }
}
