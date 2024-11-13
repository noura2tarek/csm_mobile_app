import 'package:csm_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'core/error_handler_ui/error_handler.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/services.dart';
import 'core/utils/app_strings_en.dart';
import 'data/data_source/static/lists/lists.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = ErrorHandler.handleFlutterError;
  await initialServices();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_) => runApp(const CSM()));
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
        title: AppStringsEn.appTitle,
        debugShowCheckedModeBanner: false,
        // default locale
        locale: controller.initialLanguage,
        //translations
        translations: MyTranslations(),
        // theme default in the beginning
        theme: controller.appTheme,
        // initialRoute: AppRoutes.loginRoute,
        //home: TestHomeScreen(),
        //  or need to put initialRoute when use "/"
        getPages: getPages,
      ),
    );
  }
}
