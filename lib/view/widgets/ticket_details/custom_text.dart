import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.bottomPadding = 15.0});

  final String text;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
          start: 23.0, bottom: bottomPadding, top: 10.0),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(color: AppColors.grey3),
      ),
    );
  }
}
