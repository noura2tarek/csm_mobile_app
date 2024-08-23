import 'package:csm_app/core/localization/translations.dart';
import 'package:csm_app/core/utils/bindings/initial_bindings.dart';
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
  runApp(CSM());
}

class CSM extends StatelessWidget {
  const CSM({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.find();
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
        // Bindings
        initialBinding: InitialBindings(),
        //home: Test(),
        initialRoute: AppRoutes.loginRoute,
        //  or need to put initialRoute when use "/"
        getPages: getPages,
      ),
    );
  }
}
