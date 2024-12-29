import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.bottomPadding = 15.0,
    this.startPadding = 23.0,
    this.topPadding = 10.0,
    this.fontSize = 15.0,
  });

  final String text;
  final double? fontSize;
  final double bottomPadding;
  final double startPadding;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: text.isNotEmpty,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: startPadding,
          bottom: bottomPadding,
          top: topPadding,
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.grey3,
                fontSize: fontSize,
              ),
        ),
      ),
    );
  }
}
