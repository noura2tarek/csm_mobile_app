import 'package:flutter/material.dart';

class MyDivider extends StatelessWidget {
  const MyDivider({super.key,  this.thickness = 1});

   final double thickness;
  @override
  Widget build(BuildContext context) {
    return Divider(

     thickness: thickness,
      color: Color(0xffDDDDDD),
    );
  }
}
