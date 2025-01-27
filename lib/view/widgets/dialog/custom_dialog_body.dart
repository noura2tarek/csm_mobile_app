import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDialogBody extends StatelessWidget {
  const CustomDialogBody({
    super.key,
    required this.bodyText,
    this.textAlign,
  });

  final String bodyText;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      bodyText,
      style: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(color: AppColors.black),
    );
  }
}
