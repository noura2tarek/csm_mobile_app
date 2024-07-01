import 'package:csm_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/lists/lists.dart';
import 'core/utils/app_routes.dart';


void main() {
  runApp(const CSM());
}

class CSM extends StatelessWidget {
  const CSM({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'C S M',
      debugShowCheckedModeBanner: false,
      theme: englishTheme,  // default in the begining
      initialRoute: AppRoutes.homeRoute,
      getPages: getPages,
    );
  }
}
