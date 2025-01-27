import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

enum DialogType { WARNING, SUCCESS }

class CustomDialogIcon extends StatelessWidget {
  const CustomDialogIcon({
    super.key,
    required this.type,
  });

  final DialogType type;

  @override
  Widget build(BuildContext context) {
    return Icon(
      type == DialogType.WARNING
          ? Icons.warning_amber_outlined
          : Icons.check_circle_outline,
      color: type == DialogType.WARNING ? AppColors.amber : AppColors.green,
      size: 80.0,
    );
  }
}
