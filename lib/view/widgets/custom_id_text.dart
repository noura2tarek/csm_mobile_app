import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class CustomIdText extends StatelessWidget {
  const CustomIdText({
    super.key,
    required this.id,
  });

  final String id;

  @override
  Widget build(BuildContext context) {
    return Text(
      id,
      style: Theme.of(context).textTheme.bodySmall!.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.grey3,
      ),
    );
  }
}
