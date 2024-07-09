import 'package:flutter/material.dart';

class MyDivider extends StatelessWidget {
  const MyDivider(
      {super.key, this.thickness = 1, this.horizontalPadding = 17.0});

  final double thickness;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: horizontalPadding),
      child: Divider(
        thickness: thickness,
        color: const Color(0xffDDDDDD),
      ),
    );
  }
}
