import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';

class FileRow extends StatelessWidget {
  const FileRow({
    super.key,
    required this.fileName,
    required this.fileSize,
    this.fileImage = Assets.imagesPdf,
    this.onPressed,
  });

  final String fileName;
  final String fileSize;
  final String fileImage;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 18.0, end: 10.0),
      title: Text(
        fileName,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      subtitle: Text(
        fileSize,
        style: Theme.of(context)
            .textTheme
            .bodySmall!
            .copyWith(color: AppColors.black45),
      ),
      leading: Image.asset(
        fileImage,
        height: 40.0,
        width: 35.0,
        fit: BoxFit.cover,
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: const Icon(
          Icons.cancel_outlined,
          color: AppColors.grey2,
        ),
      ),
    );
    // child: Row(
    //   children: [
    //     Image.asset(fileImage, height: 35.0 , width: 35.0,),
    //     const SizedBox(
    //       width: 10.0,
    //     ),
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Text(
    //           fileName,
    //           style: Theme.of(context).textTheme.bodySmall,
    //         ),
    //         Text(
    //           fileSize,
    //           style: Theme.of(context)
    //               .textTheme
    //               .bodySmall!
    //               .copyWith(color: AppColors.black45),
    //         ),
    //       ],
    //     ),
    //   ],
    // ),
  }
}
