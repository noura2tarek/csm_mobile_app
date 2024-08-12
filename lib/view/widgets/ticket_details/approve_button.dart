import 'package:csm_app/view/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class ApproveButton extends StatelessWidget {
  const ApproveButton({super.key, required this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 41.0,
      width: MediaQuery.of(context).size.width / 2.3,
      bgColor: AppColors.approveColor,
      borderRadius: 4.0,
      buttonText: '61'.tr,
      onPressed: onPressed,
    );
  }
}
