import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class FileRow extends StatelessWidget {
  const FileRow({
    super.key,
    required this.fileName,
    required this.fileSize,
  });

  final String fileName;
  final String fileSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(Assets.imagesPdfIcon),
        const SizedBox(
          width: 10.0,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fileName,
              style: AppStyles.poppinsRegularStyle12(color: AppColors.black),
            ),
            Text(
              fileSize,
              style:  AppStyles.poppinsRegularStyle12(color: AppColors.black45),
            ),
          ],
        ),
      ],
    );
  }
}
