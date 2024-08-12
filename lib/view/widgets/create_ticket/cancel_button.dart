import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_routes.dart';
import '../custom_button.dart';

class CancelButton extends StatelessWidget {
  const CancelButton({
    super.key,
    this.borderRadius = 29.0,
    this.height = 46.0,
  });

  final double borderRadius;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
          start: 18.0, end: 18.0, bottom: 10.0),
      child: CustomButton(
        // width: 100.0,
        bgColor: AppColors.redColor.withOpacity(0.9),
        buttonText: '43'.tr,
        borderRadius: borderRadius,
        height: height,
        onPressed: () {
          // nav back to home
          Get.offAllNamed(AppRoutes.homeLayoutRoute);
        },
      ),
    );
  }
}
