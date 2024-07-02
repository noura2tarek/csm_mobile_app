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
      title: 'CSM App',
      debugShowCheckedModeBanner: false,
      // default locale
      locale: const Locale("en"),
      // default in the beginning
      theme: englishTheme,
      initialRoute: AppRoutes.loginRoute,
      getPages: getPages,
    );
  }
}
