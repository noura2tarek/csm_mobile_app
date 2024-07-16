import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.hintText,
    this.keyboardType,
    this.obsecure = false,
    required this.validatorMethod,
    this.suffixIcon,
    required this.controller,
    this.labelText,
    this.suffixPressed,
    this.height = 54.0,
     this.borderRadius = 0.0,
  });

  final String hintText;
  final double height;
  final double borderRadius;
  final String? labelText;
  final TextInputType? keyboardType;
  final bool obsecure;
  final String? Function(String?)? validatorMethod;
  final IconData? suffixIcon;
  final void Function()? suffixPressed;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          width: 1,
          color: AppColors.grey,
        ),
      ),
      child: TextFormField(
        autovalidateMode: AutovalidateMode.disabled,
        textInputAction: TextInputAction.none,
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obsecure,
        validator: validatorMethod,
        style: AppStyles.poppinsRegularStyle16Bk,
        decoration: InputDecoration(
          contentPadding: const EdgeInsetsDirectional.all(10.0),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          hintStyle: AppStyles.poppinsRegularStyle14(color: AppColors.grey2),
          hintText: hintText,
          suffixIcon: IconButton(
            icon: Icon(suffixIcon),
            onPressed: suffixPressed,
          ),
          labelText: labelText,
        ),
      ),
    );
  }
}
