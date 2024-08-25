import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';

SnackbarController defaultSnackbar(value) {
  return Get.snackbar(
    "",
    "${value.data['message']}",
    colorText: AppColors.black2,
    backgroundColor: chooseToastColor(ToastStates.SUCCESS),
    snackPosition: SnackPosition.BOTTOM,
    messageText: Text(
      "${value.data['message']}",
      style: AppStyles.MediumStyle18.copyWith(
          fontSize: 17.0, color: AppColors.black2),
    ),
    titleText: Container(),
  );
}
