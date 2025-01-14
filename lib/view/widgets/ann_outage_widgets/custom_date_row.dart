import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDateText extends StatelessWidget {
  const CustomDateText({super.key, required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '98'.tr,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
        ),
        Directionality(
          // keep the text direction to ltr (date is in english)
          textDirection: TextDirection.ltr,
          child: Text(
            date,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
