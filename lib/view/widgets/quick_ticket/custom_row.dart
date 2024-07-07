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
              style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  fontSize: 12.0),
            ),
            Text(
              fileSize,
              style: const TextStyle(
                  color: Colors.black45,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.0),
            ),
          ],
        ),
      ],
    );
  }
}
