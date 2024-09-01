import 'package:csm_app/core/localization/translations.dart';
import 'package:csm_app/view/screens/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'core/lists/lists.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/services.dart';
import 'core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_) => runApp(CSM()));
}

class CSM extends StatelessWidget {
  const CSM({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController(), permanent: true);
    return RefreshConfiguration(
      //headerBuilder: () => WaterDropHeader(),
      footerBuilder: () => const ClassicFooter(),
      headerTriggerDistance: 80.0,
      springDescription: const SpringDescription(
        stiffness: 170,
        damping: 16,
        mass: 1.9,
      ),
      maxOverScrollExtent: 100,
      maxUnderScrollExtent: 0,
      enableScrollWhenRefreshCompleted: true,
      enableLoadingWhenFailed: true,
      hideFooterWhenNotFull: false,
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
       // home: AutoComplete(),
        initialRoute: AppRoutes.loginRoute,
        //  or need to put initialRoute when use "/"
        getPages: getPages,
      ),
    );
  }
}
