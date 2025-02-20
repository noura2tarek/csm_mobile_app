import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class MyDivider extends StatelessWidget {
  const MyDivider({
    super.key,
    this.thickness = 1,
    this.horizontalPadding = 17.0,
    this.color = AppColors.grey,
  });

  final double thickness;
  final double horizontalPadding;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: horizontalPadding),
      child: Divider(
        thickness: thickness,
        color: color,
      ),
    );
  }
}
