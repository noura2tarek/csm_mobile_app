import 'package:csm_app/core/localization/translations.dart';
import 'package:csm_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/lists/lists.dart';
import 'core/services/services.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  MyServices services = Get.find();
  String initialRoute = services.initialRoute;


  runApp( CSM(initialRoute: initialRoute,));
}

class CSM extends StatelessWidget {
  const CSM({super.key, required this.initialRoute});
  final String initialRoute;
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
      initialRoute: initialRoute,
      getPages: getPages,
    );
  }
}
