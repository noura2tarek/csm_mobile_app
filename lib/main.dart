import 'package:csm_app/core/localization/translations.dart';
import 'package:csm_app/view/screens/home/create_ticket/choose_ticket_type.dart';
import 'package:csm_app/view/screens/home/quick_ticket/quick_ticket_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/lists/lists.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/services.dart';
import 'core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  //String yourToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImNmZTA1NzZhLWY5N2EtNDE4Yy1hMjA5LTk5YzE0YjYxZDY3YiIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjA1MzQwNzAsImV4cCI6MTcyODMxMDA3MH0.4uJ0Z_jlLA2pLCVpHUSTlRUmzja0sPCxsEloImgSJYo";
  //Map<String, dynamic> decodedToken = JwtDecoder.decode(yourToken);
  // print(decodedToken);
  runApp(CSM());
}

class CSM extends StatelessWidget {
  const CSM({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController(), permanent: true);
    return GetMaterialApp(
      title: 'CSM App',
      debugShowCheckedModeBanner: false,
      // default locale
      locale: controller.initialLanguage,
      //translations
      translations: MyTranslations(),
      // theme default in the beginning
      theme: controller.appTheme,
     // home: QuickTicketScreen(),
      initialRoute: AppRoutes.loginRoute,  //  or need to put initialRoute when use "/"
      getPages: getPages,
    );
  }
}
