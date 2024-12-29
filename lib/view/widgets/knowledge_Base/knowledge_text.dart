import 'package:flutter/material.dart';

class KnowledgeText extends StatelessWidget {
  const KnowledgeText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: text.isNotEmpty,
      child: Text(
        text,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
