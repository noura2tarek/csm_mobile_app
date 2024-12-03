import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class ContainerDivider extends StatelessWidget {
  const ContainerDivider({super.key, this.height = 8.0});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: AppColors.lightWhite,
    );
  }
}
