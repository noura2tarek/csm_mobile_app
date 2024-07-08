import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class ColumnDetails extends StatelessWidget {
  const ColumnDetails(
      {super.key,
      required this.text1,
      required this.text2,
      required this.text3});

  final String text1;
  final String text2;
  final String text3;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text1,
            style: AppStyles.poppinsRegularStyle14(color: AppColors.black),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text2,
            style: AppStyles.poppinsRegularStyle14(color: AppColors.black),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text3,
            style: AppStyles.poppinsRegularStyle14(color: AppColors.black),
          ),
        ),
      ],
    );
  }
}
