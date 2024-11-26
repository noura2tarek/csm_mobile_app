import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';

SnackbarController defaultSnackBar({
  required String message,
  required Color color,
  Color textColor = AppColors.black2,
}) {
  return Get.snackbar(
    "",
    message,
    colorText: textColor,
    backgroundColor: color,
    duration: const Duration(seconds: 2),
    snackPosition: SnackPosition.BOTTOM,
    messageText: Text(
      message,
      style: AppStyles.mediumStyle18.copyWith(
        fontSize: 16.0,
        color: textColor,
      ),
    ),
    titleText: Container(),
  );
}
