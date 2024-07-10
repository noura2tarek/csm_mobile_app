
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../custom_button.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.onPressed,
  });

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 18.0, vertical: 10.0),
      child: CustomButton(
        buttonText: '40'.tr,
        borderRadius: 29.0,
        height: 46.0,
        onPressed: onPressed,
      ),
    );
  }
}