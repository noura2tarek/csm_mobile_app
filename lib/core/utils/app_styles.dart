import 'dart:ui';

import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static const TextStyle boldStyle = TextStyle(fontWeight: FontWeight.bold);

  /* ----------------- poppins regular style ------------------ */

  static const TextStyle poppinsRegularStyle10 = TextStyle(
      color: Color(0xff000000),
      fontWeight: FontWeight.w400,
      fontSize: 10,
      fontFamily: 'Poppins');
  static const TextStyle poppinsRegularStyle12 = TextStyle(
      color: Color(0xff000000),
      fontWeight: FontWeight.w400,
      fontSize: 12,
      fontFamily: 'Poppins');
  static const TextStyle poppinsRegularStyle14 = TextStyle(
      color: Color(0xff000000),
      fontWeight: FontWeight.w400,
      fontSize: 14,
      fontFamily: 'Poppins');
  static const TextStyle poppinsRegularStyle16 = TextStyle(
      color: Color(0xff000000),
      fontWeight: FontWeight.w400,
      fontSize: 16,
      fontFamily: 'Poppins');
  static  TextStyle poppinsRegularStyle18({Color color = AppColors.black, FontWeight fontWeight = FontWeight.w600}) => TextStyle(
      color: color,
      fontWeight: fontWeight,
      fontSize: 18.0,
      fontFamily: 'Poppins');


  /* ----------------- poppins Medium style ------------------ */
  static const TextStyle poppinsMediumStyle16 = TextStyle(
      color: Color(0xffffffff),
      fontWeight: FontWeight.w500,
      fontSize: 16,
      fontFamily: 'Poppins');
  static const TextStyle poppinsMediumStyle18 = TextStyle(
      color: Color(0xffffffff),
      fontWeight: FontWeight.w500,
      fontSize: 18,
      fontFamily: 'Poppins');
  static const TextStyle poppinsMediumStyle14 = TextStyle(
      color: Color(0xff0D0D0D),
      fontWeight: FontWeight.w500,
      fontSize: 14,
      fontFamily: 'Poppins');

/* ----------------- Cairo light style ------------------ */
  static const TextStyle cairoLightStyle11 = TextStyle(
    color: Color(0xff0D0D0D),
    fontWeight: FontWeight.w400,
    fontSize: 11,
    fontFamily: 'Cairo',
  );

}
