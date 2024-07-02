import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class ChooseTicketContainer extends StatelessWidget {
  const ChooseTicketContainer(
      {super.key,
      required this.onTab,
      required this.imageLink,
      required this.text,
      required this.containerColor});

  final void Function()? onTab;
  final String imageLink;
  final String text;
  final Color containerColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTab,
      child: Container(
        height: 183.0,
        width: 183.0,
        decoration: BoxDecoration(
          color: containerColor,
          border: Border.all(color: AppColors.grey),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(imageLink),
            Text(
              text,
              style:
                  AppStyles.poppinsRegularStyle18(fontWeight: FontWeight.w400),
            )
          ],
        ),
      ),
    );
  }
}
