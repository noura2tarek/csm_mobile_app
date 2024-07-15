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

  static TextStyle poppinsRegularStyle11({Color color = AppColors.black}) =>
      TextStyle(
        color: color,
        fontWeight: FontWeight.w400,
        fontSize: 11,
        fontFamily: 'Poppins',
      );

  static TextStyle poppinsRegularStyle12({Color color = AppColors.white}) =>
      TextStyle(
        color: color,
        fontWeight: FontWeight.w400,
        fontSize: 12,
        fontFamily: 'Poppins',
      );

  static TextStyle poppinsRegularStyle13({Color color = AppColors.white}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w400,
          fontSize: 13,
          fontFamily: 'Poppins');

  static TextStyle poppinsRegularStyle14(
          {Color color = AppColors.primaryColor, double fontSize = 14.0}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w400,
          fontSize: fontSize,
          fontFamily: 'Poppins');

  static TextStyle poppinsRegularStyle15(
          {Color color = AppColors.primaryColor}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.normal,
          fontSize: 15.0,
          fontFamily: 'Poppins');

  static const TextStyle poppinsRegularStyle16Bk =
      TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.w400,
          fontSize: 16,
          fontFamily: 'Poppins');
  static const TextStyle poppinsRegularStyle16Pc =
  TextStyle(
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      fontFamily: 'Poppins');
  static  TextStyle poppinsRegularStyle16 ({Color color = AppColors.primaryColor}) =>
  TextStyle(
      color: color,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      fontFamily: 'Poppins');

  static const TextStyle poppinsRegularStyle17 = TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 17,
      fontFamily: 'Poppins');
  static const TextStyle poppinsRegularStyle18 = TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 18.0,
      fontFamily: 'Poppins',
  );

  static TextStyle poppinsRegularStyle24(
          {Color color = AppColors.primaryColor,
          FontWeight fontWeight = FontWeight.normal}) =>
      TextStyle(
          color: color,
          fontWeight: fontWeight,
          fontSize: 24.0,
          fontFamily: 'Poppins');

  /* ----------------- poppins Medium style ------------------ */
  static TextStyle poppinsMediumStyle13({Color color = AppColors.black}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 13,
          fontFamily: 'Poppins');
  static const TextStyle poppinsMediumStyle14 = TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w500,
      fontSize: 14,
      fontFamily: 'Poppins');

  static TextStyle poppinsMediumStyle16({Color color = AppColors.primaryColor}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          fontFamily: 'Poppins');
  static TextStyle poppinsMediumStyle17({Color color = AppColors.primaryColor}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 17,
          fontFamily: 'Poppins');
  static TextStyle poppinsMediumStyle18({Color color = AppColors.white}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 18,
          fontFamily: 'Poppins');

  static TextStyle poppinsMediumStyle19({Color color = AppColors.black}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 19,
          fontFamily: 'Poppins');

  static const TextStyle poppinsMediumStyle25 =
      TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.w500,
          fontSize: 25,
          fontFamily: 'Poppins');

  /* ----------------- poppins Semi Bold style ------------------ */

  static const TextStyle poppinsSemiBoldStyle14 = TextStyle(
    color: AppColors.black,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    fontFamily: 'Poppins',
  );

  static const TextStyle poppinsStyle18 = TextStyle(
      color: AppColors.black2,
      fontWeight: FontWeight.w600,
      fontSize: 18,
      fontFamily: 'Poppins');

  static TextStyle poppinsSemiBoldStyle20({Color color = AppColors.black}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 20,
          fontFamily: 'Poppins');

  /* ----------------- poppins Bold style ------------------ */

  static TextStyle poppinsBoldStyle16({Color color = AppColors.primaryColor}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 16,
          fontFamily: 'Poppins');

/* ----------------- Cairo light style ------------------ */
  static const TextStyle cairoLightStyle11 = TextStyle(
    color: Color(0xff0D0D0D),
    fontWeight: FontWeight.w400,
    fontSize: 11,
    fontFamily: 'Cairo',
  );

/* ----------------- DM_Sans regular style ------------------ */
  static TextStyle dmSansRegularStyle14({Color color = AppColors.white}) =>
      TextStyle(
          color: color,
          fontWeight: FontWeight.w400,
          fontSize: 14,
          fontFamily: 'DM_Sans');
}
