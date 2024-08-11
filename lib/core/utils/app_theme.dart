import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';

/* ---------- English  theme-----------*/

ThemeData englishTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  primaryColorLight: AppColors.primaryColor,
  colorScheme:
      ColorScheme.fromSeed(seedColor: AppColors.primaryColor.withOpacity(0.9)),
  useMaterial3: true,
  fontFamily: "Poppins",
  scaffoldBackgroundColor: AppColors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primaryColor,
    centerTitle: true,
    titleTextStyle: AppStyles.MediumStyle18,
    iconTheme: IconThemeData(color: AppColors.white),
    elevation: 4.0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: const BorderSide(color: AppColors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: const BorderSide(color: AppColors.grey),
    ),
  ),
  textTheme: const TextTheme(
    titleSmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 10,
    ),
    titleMedium: TextStyle(
      color: AppColors.black2,
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
    titleLarge: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: 20,
    ),
    displaySmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    headlineLarge: TextStyle(
      fontSize: 25.0,
      fontWeight: FontWeight.w500,
      color: AppColors.black, //black
    ),
    headlineMedium: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.normal,
      color: AppColors.primaryColor, //black
    ),
    headlineSmall: TextStyle(
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 17,
    ),
    bodyLarge: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 17,
    ),
    bodyMedium: TextStyle(
      fontSize: 15.0,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 12.0,
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    elevation: 1.0,
    backgroundColor: AppColors.lightWhite2.withOpacity(0.6),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primaryColor,
    selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
    unselectedItemColor: AppColors.grey2.withOpacity(0.8),
    unselectedIconTheme: IconThemeData(color: AppColors.grey2.withOpacity(0.8)),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.primaryColor,
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      textStyle: const TextStyle(
        color: AppColors.primaryColor,
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
        side: BorderSide(color: AppColors.primaryColor, width: 2.0),
      ),
    ),
  ),
);

/* ---------- Arabic theme-----------*/
ThemeData arabicTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  primaryColorLight: AppColors.primaryColor,
  colorScheme:
      ColorScheme.fromSeed(seedColor: AppColors.primaryColor.withOpacity(0.9)),
  useMaterial3: true,
  fontFamily: "Cairo",
  scaffoldBackgroundColor: AppColors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primaryColor,
    centerTitle: true,
    titleTextStyle: AppStyles.MediumStyle18,
    iconTheme: IconThemeData(color: AppColors.white),
    elevation: 4.0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: const BorderSide(color: AppColors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: const BorderSide(color: AppColors.grey),
    ),
  ),
  textTheme: const TextTheme(
    titleSmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 10,
    ),
    titleMedium: TextStyle(
      color: AppColors.black2,
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
    titleLarge: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: 20,
    ),
    displaySmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    headlineLarge: TextStyle(
      fontSize: 25.0,
      fontWeight: FontWeight.w500,
      color: AppColors.black, //black
    ),
    headlineMedium: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.normal,
      color: AppColors.primaryColor, //black
    ),
    headlineSmall: TextStyle(
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 17,
    ),
    bodyLarge: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 17,
    ),
    bodyMedium: TextStyle(
      fontSize: 15.0,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      fontSize: 12.0,
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    elevation: 1.0,
    backgroundColor: AppColors.lightWhite2.withOpacity(0.6),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primaryColor,
    selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
    unselectedItemColor: AppColors.grey2.withOpacity(0.8),
    unselectedIconTheme: IconThemeData(color: AppColors.grey2.withOpacity(0.8)),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.primaryColor,
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      textStyle: const TextStyle(
        color: AppColors.primaryColor,
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
        side: BorderSide(color: AppColors.primaryColor, width: 2.0),
      ),
    ),
  ),
);
