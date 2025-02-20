import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../utils/app_strings_en.dart';
import '../utils/app_theme.dart';

class LocaleController extends GetxController {
  //initial locale
  Locale? initialLanguage;

  // value in drop down button
  String languageValue = 'English';

  // initial theme
  ThemeData appTheme = englishTheme;

  //-- Change lang method --//
  void changeLang(String? lang) {
    languageValue = lang ?? 'English';
    Locale locale = Locale(lang == 'English' ? 'en' : 'ar');
    // save lang code
    CacheHelper.savaData(
        key: AppStringsEn.langKey, value: lang == 'English' ? 'en' : 'ar');
    appTheme = lang == 'English' ? englishTheme : arabicTheme;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
    update();
  }

  // initialize controller
  @override
  void onInit() async {
    String? sharedPrefLang =
        CacheHelper.getData(key: AppStringsEn.langKey) as String?;
    if (sharedPrefLang == "ar") {
      initialLanguage = const Locale("ar");
      appTheme = arabicTheme;
      languageValue = 'Arabic';
    } else if (sharedPrefLang == "en") {
      initialLanguage = const Locale("en");
      appTheme = englishTheme;
      languageValue = 'English';
    } else {
      initialLanguage = Get.deviceLocale;
      // the initialLanguage will be the device initialLanguage,
      // when the user open the application in the first time
      appTheme = englishTheme;
    }
    super.onInit();
  }
}
