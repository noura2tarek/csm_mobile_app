import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.buttonText,
      this.height = 50.0,
      this.borderRadius,
      required this.onPressed,
      this.width = double.infinity,
      this.bgColor = AppColors.primaryColor});

  final String buttonText;
  final double height;
  final double width;
  final double? borderRadius;
  final Color bgColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius:
            borderRadius != null ? BorderRadius.circular(borderRadius!) : null,
      ),
      child: MaterialButton(
        shape: borderRadius != null
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius!,
                ),
                borderSide: BorderSide.none,
              )
            : null,
        height: height,
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: AppStyles.poppinsRegularStyle15(color: AppColors.white),
        ),
      ),
    );
  }
}
