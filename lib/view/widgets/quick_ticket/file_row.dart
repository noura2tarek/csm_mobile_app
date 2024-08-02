import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class FileRow extends StatelessWidget {
  const FileRow({
    super.key,
    required this.fileName,
    required this.fileSize,
    this.fileImage = Assets.imagesPdf,
  });

  final String fileName;
  final String fileSize;
  final String fileImage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(fileImage),
        const SizedBox(
          width: 10.0,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fileName,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              fileSize,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: AppColors.black45),
            ),
          ],
        ),
      ],
    );
  }
}
