import 'package:flutter/material.dart';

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
    this.height = 55.0,
  });

  final String hintText;
  final double height;
  final String? labelText;
  final TextInputType? keyboardType;
  final bool obsecure;
  final String? Function(String?)? validatorMethod;
  final IconData? suffixIcon;
  final void Function()? suffixPressed;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obsecure,
        validator: validatorMethod,
        decoration: InputDecoration(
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
