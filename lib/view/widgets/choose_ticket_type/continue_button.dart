import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../custom_button.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({super.key, this.onPressed});
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return CustomButton(
      buttonText: '83'.tr,
      onPressed: onPressed,
      borderRadius: 29.0,
      height: 46.0,
    );
  }
}
