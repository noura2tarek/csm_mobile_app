import 'package:csm_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';

/* ---------- English  theme-----------*/

ThemeData englishTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  primaryColorLight: AppColors.primaryColor,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor.withOpacity(0.9)),
  useMaterial3: true,
  fontFamily: "Poppins",
  scaffoldBackgroundColor: AppColors.white,
  appBarTheme:  AppBarTheme(
    backgroundColor: AppColors.primaryColor,
    centerTitle: true,
    titleTextStyle: AppStyles.poppinsMediumStyle18(),
    iconTheme:  IconThemeData(color: AppColors.white),
    elevation: 4.0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
    ),
  ),
  textTheme: TextTheme(
    headlineMedium: TextStyle(
      fontSize: 25.0,
      fontWeight: FontWeight.bold,
      color: AppColors.primaryColor, //black
    ),
    headlineLarge: TextStyle(
      fontSize: 26.0,
      fontWeight: FontWeight.w600,
      color: AppColors.primaryColor, //black
    ),
    bodyLarge: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      height: 1.66,
      color: AppColors.darkGrey,
    ),
    bodyMedium: TextStyle(
      fontSize: 15.0,
      color: AppColors.grey.withOpacity(0.8),
      fontWeight: FontWeight.w500,
    ),
    bodySmall: TextStyle(
      fontSize: 13.2,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: AppColors.black2, //AppColors.grey.withOpacity(0.8)
    ),
  ),
  bottomNavigationBarTheme:  BottomNavigationBarThemeData(
    elevation: 1.0,
    backgroundColor: AppColors.lightWhite2.withOpacity(0.6),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primaryColor,
    selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
    unselectedItemColor: AppColors.grey2.withOpacity(0.8),
    unselectedIconTheme: IconThemeData(color:AppColors.grey2.withOpacity(0.8)),
  ),
);


 /* ---------- Arabic theme-----------*/
ThemeData arabicTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  primaryColorLight: AppColors.primaryColor,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor.withOpacity(0.9)),
  useMaterial3: true,
  fontFamily: "Cairo",
  scaffoldBackgroundColor: AppColors.white,
  appBarTheme:  AppBarTheme(
    backgroundColor: AppColors.primaryColor,
    centerTitle: true,
    titleTextStyle: AppStyles.poppinsMediumStyle18(),
    iconTheme:  const IconThemeData(color: AppColors.white),
    elevation: 4.0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.0),
      borderSide: BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
    ),
  ),
  // textTheme: TextTheme(
  //   headlineMedium: TextStyle(
  //     fontSize: 25.0,
  //     fontWeight: FontWeight.bold,
  //     color: AppColors.primaryColor,
  //   ),
  //   headlineLarge: TextStyle(
  //     fontSize: 26.0,
  //     fontWeight: FontWeight.w600,
  //     color: AppColors.primaryColor,
  //   ),
  //   bodyLarge: const TextStyle(
  //     fontSize: 16.0,
  //     fontWeight: FontWeight.w500,
  //     height: 1.66,
  //     color: AppColors.darkGrey,
  //   ),
  //   bodyMedium: TextStyle(
  //     fontSize: 15.0,
  //     color: AppColors.grey.withOpacity(0.8),
  //     fontWeight: FontWeight.w500,
  //   ),
  //   bodySmall: const TextStyle(
  //     fontSize: 13.2,
  //     fontWeight: FontWeight.w500,
  //     height: 1.4,
  //     color: AppColors.black2, //AppColors.grey.withOpacity(0.8)
  //   ),
  // ),
  bottomNavigationBarTheme:  BottomNavigationBarThemeData(
    elevation: 1.0,
    backgroundColor: AppColors.lightWhite2.withOpacity(0.6),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primaryColor,
    selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
    unselectedItemColor: AppColors.grey2.withOpacity(0.8),
    unselectedIconTheme: IconThemeData(color:AppColors.grey2.withOpacity(0.8)),
  ),
);