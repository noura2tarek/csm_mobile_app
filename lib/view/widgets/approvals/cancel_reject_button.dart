import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../custom_button.dart';

class CancelRejectButton extends StatelessWidget {
  const CancelRejectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      width: 100.0,
      height: 40.0,
      textColor: AppColors.black,
      bgColor: AppColors.grey300!.withValues(alpha: 0.6),
      buttonText: '43'.tr,
      onPressed: () => Get.back(),
    );
  }
}
