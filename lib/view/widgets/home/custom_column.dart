import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';

class CustomColumn extends StatelessWidget {
  const CustomColumn(
      {super.key, this.onTab, required this.imageLink, required this.text, required this.circleBackGroundColor});

  final void Function()? onTab;
  final String imageLink;
  final String text;
  final Color circleBackGroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTab,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: circleBackGroundColor,
            radius: 41.0,
            child: Image.asset(
              imageLink,
              width: 33.0,
              height: 28.0,
            ),
          ),
          const SizedBox(
            height: 10.0,
          ),
          Text(
            text,
            style: AppStyles.poppinsMediumStyle13(),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
