import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../custom_button.dart';

class RejectButton extends StatelessWidget {
  const RejectButton({super.key, required this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 41.0,
      width: MediaQuery.of(context).size.width / 2.3,
      bgColor: AppColors.redColor,
      borderRadius: 4.0,
      buttonText: '62'.tr,
      onPressed: onPressed,
    );
  }
}
