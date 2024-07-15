import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/utils/app_styles.dart';

class AddAttachmentButton extends StatelessWidget {
  const AddAttachmentButton({super.key, required this.onTab});
  final void Function()? onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: AppColors.grey.withOpacity(0.2),
      onTap: onTab,
      child: SizedBox(
        height: 40.0,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 8.0, vertical: 8.0),
          child: Row(
            children: [
              Image.asset(Assets.imagesAttachment),
              const SizedBox(
                width: 25.0,
              ),
              Text(
                '39'.tr,  // add attachment
                style: AppStyles.poppinsRegularStyle16(color: AppColors.grey3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
