import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class PleaseCustomText extends StatelessWidget {
  const PleaseCustomText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 16.0,
              color: AppColors.primaryColor,
            ),
      ),
    );
  }
}
