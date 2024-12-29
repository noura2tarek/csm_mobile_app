import 'package:flutter/material.dart';
import '../../../core/functions/functions.dart';

class CustomDescriptionText extends StatelessWidget {
  const CustomDescriptionText({super.key, required this.subTitle});
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: subTitle.isNotEmpty,
      child: Text(
        capitalize(subTitle),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: Theme.of(context).textTheme.bodySmall!.copyWith(
          fontWeight: FontWeight.w400,
          fontSize: 14.0,
        ),
      ),
    );
  }
}
