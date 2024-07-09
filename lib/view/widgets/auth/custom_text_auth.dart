import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomTextAuth extends StatelessWidget {
  const CustomTextAuth({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 26.0),
      child: Text(
        textAlign: TextAlign.center,
        text,
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}