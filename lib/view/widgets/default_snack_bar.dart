import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';

SnackbarController defaultSnackBar({required String message, required Color color}) {
  return Get.snackbar(
    "",
    message,
    colorText: AppColors.black2,
    backgroundColor: color,
    snackPosition: SnackPosition.BOTTOM,
    messageText: Text(
      message,
      style: AppStyles.MediumStyle18.copyWith(
          fontSize: 16.0, color: AppColors.black2),
    ),
    titleText: Container(),
  );
}
