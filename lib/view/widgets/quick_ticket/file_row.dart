import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class FileRow extends StatelessWidget {
  const FileRow({
    super.key,
    required this.fileName,
    this.fileSize,
    this.fileImage = Assets.imagesFileIcon,
    this.onPressed,
    this.icon = Icons.cancel_outlined,
    this.startPadding = 18.0,
    this.trailingVisibility = true,
    this.onTap,
  });

  final String fileName;
  final String? fileSize;
  final String fileImage;
  final void Function()? onPressed;
  final IconData? icon;
  final double startPadding;
  final bool trailingVisibility;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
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
      leading: SvgPicture.asset(
        fileImage,
        height: 35.0,
        width: 35.0,
        fit: BoxFit.cover,
      ),
      trailing: Visibility(
        visible: trailingVisibility,
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(
            icon,
            color: AppColors.grey2,
          ),
        ),
      ),
    );
  }
}
