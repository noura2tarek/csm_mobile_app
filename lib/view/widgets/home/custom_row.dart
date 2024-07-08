import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_styles.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({super.key, required this.title, required this.onPressed});

  final String title;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: AppStyles.poppinsStyle18,
        ),
        const Spacer(),
        TextButton(
          onPressed: onPressed,
          child: Text(
            '15'.tr,
            style: AppStyles.poppinsRegularStyle14(),
          ),
        ),
      ],
    );
  }
}
