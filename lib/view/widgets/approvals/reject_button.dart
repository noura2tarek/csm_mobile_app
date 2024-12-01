import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../custom_button.dart';

class RejectButton extends StatelessWidget {
  const RejectButton({
    super.key,
    required this.onPressed,
    this.bgColor = AppColors.redColor,
    this.borderRadius = 4.0,
  });

  final void Function()? onPressed;
  final Color bgColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 41.0,
      width: MediaQuery.of(context).size.width / 2.3,
      bgColor: bgColor,
      borderRadius: borderRadius,
      buttonText: '62'.tr,
      onPressed: onPressed,
    );
  }
}
