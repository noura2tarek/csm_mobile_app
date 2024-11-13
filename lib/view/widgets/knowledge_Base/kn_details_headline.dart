import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class KnDetailsHeadline extends StatelessWidget {
  const KnDetailsHeadline({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
            fontSize: 16.0,
          ),
    );
  }
}
