import 'package:csm_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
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
    return RefreshConfiguration(
      //headerBuilder: () => WaterDropHeader(),        // Configure the default header indicator. If you have the same header indicator for each page, you need to set this
      footerBuilder: () =>
          const ClassicFooter(), // Configure default bottom indicator
      headerTriggerDistance: 80.0, // header trigger refresh trigger distance
      springDescription: const SpringDescription(
        stiffness: 170,
        damping: 16,
        mass: 1.9,
      ), // custom spring back animate,the props meaning see the flutter api
      maxOverScrollExtent:
          100, //The maximum dragging range of the head. Set this property if a rush out of the view area occurs
      maxUnderScrollExtent: 0, // Maximum dragging range at the bottom
      enableScrollWhenRefreshCompleted:
          true, //This property is incompatible with PageView and TabBarView. If you need TabBarView to slide left and right, you need to set it to true.
      enableLoadingWhenFailed:
          true, //In the case of load failure, users can still trigger more loads by gesture pull-up.
      hideFooterWhenNotFull:
          false, // Disable pull-up to load more functionality when Viewport is less than one screen
      enableBallisticLoad: true,
      child: GetMaterialApp(
        title: 'CSM App',
        debugShowCheckedModeBanner: false,
        // default locale
        locale: controller.initialLanguage,
        //translations
        translations: MyTranslations(),
        // theme default in the beginning
        theme: controller.appTheme,
        //home: Test(),
        initialRoute:
            AppRoutes.loginRoute, //  or need to put initialRoute when use "/"
        getPages: getPages,
      ),
    );
  }
}
