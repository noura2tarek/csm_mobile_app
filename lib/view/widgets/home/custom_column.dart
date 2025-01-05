import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomColumn extends StatelessWidget {
  const CustomColumn(
      {super.key, this.onTab, required this.imageLink, required this.text});

  final void Function()? onTab;
  final String imageLink;
  final String text;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.orange.withValues(alpha: (0.7)),
            radius: 41.0,
            child: Image.asset(
              color: AppColors.white,
              imageLink,
              width: 34.0,
              height: 33.0,
            ),
          ),
          const SizedBox(
            height: 10.0,
          ),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.0,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
