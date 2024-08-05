import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PleaseAnswerText extends StatelessWidget {
  const PleaseAnswerText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
      child: Text(
        '68'.tr,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
