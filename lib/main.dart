import 'package:csm_app/core/localization/translations.dart';
import 'package:csm_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/lists/lists.dart';
import 'core/services/services.dart';
import 'core/utils/app_routes.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();




  runApp( CSM());
}

class CSM extends StatelessWidget {
  const CSM({super.key, });
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CSM App',
      debugShowCheckedModeBanner: false,
      // default locale
      locale: const Locale("en"),
      //translations
      translations: MyTranslations(),
      // default in the beginning
      theme: englishTheme,
      initialRoute: AppRoutes.homeLayoutRoute,  //  or need to put initialRoute when use "/"
      getPages: getPages,
    );
  }
}
