import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDateText extends StatelessWidget {
  const CustomDateText({super.key, required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Text(
      '${'98'.tr} $date',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
    );
  }
}
