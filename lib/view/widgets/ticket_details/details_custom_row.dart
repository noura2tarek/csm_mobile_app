import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class DetailsCustomRow extends StatelessWidget {
  const DetailsCustomRow(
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
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text1,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text2,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text3,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text4,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 12.0,
        ),
        // second column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text5,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text6,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text7,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10.0),
                child: Text(
                  text8,
                  style:
                      AppStyles.poppinsRegularStyle14(color: AppColors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
