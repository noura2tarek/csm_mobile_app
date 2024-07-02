import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.buttonText,
      this.height = 50.0,
      this.borderRadius,
      this.onPressed});

  final String buttonText;
  final double height;
  final double? borderRadius;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50.0,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius:
            borderRadius != null ? BorderRadius.circular(borderRadius!) : null,
      ),
      child: MaterialButton(
        height: height,
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 15.0,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
