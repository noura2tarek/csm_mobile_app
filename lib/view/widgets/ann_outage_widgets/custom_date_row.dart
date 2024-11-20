import 'package:flutter/material.dart';

class CustomDateText extends StatelessWidget {
  const CustomDateText({super.key, required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Created from: $date',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
    );
  }
}
