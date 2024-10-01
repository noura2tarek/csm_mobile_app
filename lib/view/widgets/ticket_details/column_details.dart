import 'package:flutter/material.dart';

class ColumnDetails extends StatelessWidget {
  const ColumnDetails(
      {super.key,
      required this.text1,
      required this.text2,
      required this.text3});

  final String text1;
  final String text2;
  final String text3;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text1,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style:
                Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text2,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style:
                Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: Text(
            text3,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style:
                Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14.0),
          ),
        ),
      ],
    );
  }
}
