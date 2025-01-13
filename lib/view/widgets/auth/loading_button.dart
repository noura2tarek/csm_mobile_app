import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class LoadingAuthButton extends StatelessWidget {
  const LoadingAuthButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50.0,
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.7),
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(vertical: 8.0),
          child: CircularProgressIndicator(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
