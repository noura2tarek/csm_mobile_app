import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class ContainerDivider extends StatelessWidget {
  const ContainerDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 8.0,
      child: Container(
        color: AppColors.lightWhite,
      ),
    );
  }
}
