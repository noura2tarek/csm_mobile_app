import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_colors.dart';

class ChooseTicketContainer extends StatelessWidget {
  const ChooseTicketContainer(
      {super.key,
      required this.onTab,
      required this.imageLink,
      required this.text,
      required this.containerColor,
      this.textColor = AppColors.black});

  final void Function()? onTab;
  final String imageLink;
  final String text;
  final Color containerColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTab,
      child: Container(
        //183
        height: Get.height * 0.26,
        width: Get.width * 0.5,
        decoration: BoxDecoration(
          color: containerColor,
          border: Border.all(color: AppColors.grey),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              imageLink,
              color: AppColors.orange.withValues(alpha: 0.7),
            ),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 18.0,
                  color: textColor,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
