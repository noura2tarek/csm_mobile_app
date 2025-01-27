import 'package:flutter/material.dart';

class CustomDialogTitle extends StatelessWidget {
  const CustomDialogTitle({
    super.key,
    required this.title,
    this.fontWeight = FontWeight.w600,
    this.fontSize = 17.0,
  });

  final String title;
  final FontWeight fontWeight;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: fontWeight,
            fontSize: fontSize,
          ),
    );
  }
}
