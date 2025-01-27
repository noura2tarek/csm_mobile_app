import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OkButton extends StatelessWidget {
  const OkButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 40.0,
      borderRadius: 13,
      buttonText: '185'.tr,
      onPressed: () {
        Navigator.pop(context);
      },
      bgColor: AppColors.primaryColor,
    );
  }
}
