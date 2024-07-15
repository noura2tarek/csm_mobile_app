import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/services.dart';
import '../utils/app_theme.dart';

class LocaleController extends GetxController {
  MyServices services = Get.find();

  //initial locale
  Locale? initialLanguage;
  String languageValue ='English'; // value in drop down button

  // initial theme
  ThemeData appTheme = englishTheme;

  //change lang method
  void changeLang(String? lang) {
    languageValue = lang ?? 'English';
    Locale locale = Locale(lang == 'English'? 'en' :'ar');
    update();
    services.sharedPreferences.setString("lang", lang == 'English'? 'en' : 'ar' );  // save lang code
    appTheme = lang == 'English'? englishTheme : arabicTheme;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  @override
  void onInit() async {
    String? sharedPrefLang = services.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      initialLanguage = const Locale("ar");
      appTheme = arabicTheme;
      languageValue = 'Arabic';
    } else if (sharedPrefLang == "en") {
      initialLanguage = const Locale("en");
      appTheme = englishTheme;
      languageValue = 'English';
    } else {
      initialLanguage = Get
          .deviceLocale; //the initialLanguage will be the device initialLanguage, when the user open the application in the first time
      appTheme = englishTheme;
    }
    super.onInit();
  }
}
