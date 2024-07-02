import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.hintText,
    this.keyboardType,
    this.obsecure = false,
    required this.validatorMethod,
  });

  final String hintText;
  final TextInputType? keyboardType;
  final bool obsecure;
  final String? Function(String?)? validatorMethod;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55.0,
      child: TextFormField(
        keyboardType: keyboardType,
        obscureText: obsecure,
        validator: validatorMethod,
        decoration: InputDecoration(
          hintText: hintText,
        ),
      ),
    );
  }
}
