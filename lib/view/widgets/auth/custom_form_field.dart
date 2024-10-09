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
    this.borderRadius = 4.0,
    this.onFieldSubmitted,
    this.onChanged,
    this.enabled,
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
  final void Function(String)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final bool? enabled;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        onChanged: onChanged,
        enabled: enabled,
        onFieldSubmitted: onFieldSubmitted,
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obsecure,
        validator: validatorMethod,
        // style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        //       color: AppColors.black,
        //       fontSize: 16.0,
        //     ),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: const BorderSide(color: AppColors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: const BorderSide(color: AppColors.grey),
          ),
          contentPadding: const EdgeInsetsDirectional.all(10.0),
          hintStyle: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(fontSize: 14.0, color: AppColors.grey2),
          hintText: hintText,
          suffixIcon: suffixIcon != null ? IconButton(
            icon: Icon(suffixIcon),
            onPressed: suffixPressed,
          ) : null,
          labelText: labelText,
        ),
      ),
    );
  }
}
