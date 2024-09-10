import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class FileRow extends StatelessWidget {
  const FileRow({
    super.key,
    required this.fileName,
    this.fileSize,
    this.fileImage = Assets.imagesFileIcon,
    this.onPressed,
    this.icon,
    this.startPadding = 18.0,
  });

  final String fileName;
  final String? fileSize;
  final String fileImage;
  final void Function()? onPressed;
  final IconData? icon;
  final double startPadding;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding:
          EdgeInsetsDirectional.only(start: startPadding, end: 10.0),
      title: Text(
        fileName,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13),
      ),
      subtitle: fileSize != null
          ? Text(
              fileSize!,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: AppColors.black45),
            )
          : null,
      leading: Image.asset(
        fileImage,
        height: 35.0,
        width: 35.0,
        fit: BoxFit.cover,
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: AppColors.grey2,
        ),
      ),
    );
  }
}
