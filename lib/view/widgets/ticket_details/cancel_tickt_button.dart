import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';
import '../custom_button.dart';

class CancelTicketButton extends StatelessWidget {
  const CancelTicketButton({super.key, required this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 41.0,
      //width: MediaQuery.of(context).size.width / 2.0,
      bgColor: AppColors.primaryColor.withOpacity(0.8),
      borderRadius: 4.0,
      buttonText: '43'.tr,
      onPressed: onPressed,
    );
  }
}
