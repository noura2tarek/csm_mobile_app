import 'package:csm_app/core/localization/translations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'core/error_handler_ui/error_handler.dart';
import 'core/localization/locale_controller.dart';
import 'core/services/services.dart';
import 'core/utils/app_strings_en.dart';
import 'data/data_source/static/lists/lists.dart';
import 'firebase_options.dart';
//
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = ErrorHandler.handleFlutterError;
  await initialServices();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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
        // Default locale
        locale: controller.initialLanguage,
        // Translations
        translations: MyTranslations(),
        // Default theme in the beginning
        theme: controller.languageValue == 'English'
            ? controller.appTheme.copyWith(
                textTheme:
                    GoogleFonts.poppinsTextTheme(controller.appTheme.textTheme),
              )
            : controller.appTheme.copyWith(
                textTheme:
                    GoogleFonts.cairoTextTheme(controller.appTheme.textTheme),
              ),
        // initialRoute: AppRoutes.loginRoute,
        // no need to put initialRoute when use "/"
        getPages: getPages,
      ),
    );
  }
}
