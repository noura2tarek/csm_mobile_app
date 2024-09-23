import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static const TextStyle boldStyle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 18.0,
    color: AppColors.black,
  );

  ///// --app bar title text style ----//////
  static const TextStyle mediumStyle18 = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w500,
    fontSize: 18,
  );
}
