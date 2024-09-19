import 'package:flutter/material.dart';

class DetailsCustomText extends StatelessWidget {
  const DetailsCustomText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 10.0),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style:
        Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0),
      ),
    );
  }
}
