import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({super.key, required this.title, required this.onPressed, required this.isListEmpty});

  final String title;
  final bool isListEmpty;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const Spacer(),
        Visibility(
          visible: !isListEmpty,
          child: TextButton(
            onPressed: onPressed,
            child: Text(
              '15'.tr,
              style:Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0, color: AppColors.primaryColor),
            ),
          ),
        ),
      ],
    );
  }
}
