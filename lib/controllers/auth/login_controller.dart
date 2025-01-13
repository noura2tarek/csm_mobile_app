import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/local/secure_storage.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class LoginController extends GetxController {
  // login method //
  login({
    required String email,
    required String password,
  });

  // change password visibility //
  changePasswordVisibility();
  rememberMeMethod(bool? value,
      {required String email, required String password});
  goToForgetPassword();

  // log out //
  logOut();
}

class LoginControllerImp extends LoginController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late LocaleController localeController;
  IconData suffixIcon = Icons.visibility_outlined;
  bool secure = true;
  late bool checkValue;
  Rx<bool> isLoading = false.obs;

  //late HomeLayoutControllerImp homeLayoutController;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    emailController.text = userEmail ?? '';
    passwordController.text = userPassword ?? '';
    localeController = Get.find<LocaleController>();
    checkValue = rememberMeValue == 'true' ? true : false;
    //homeLayoutController = Get.put(HomeLayoutControllerImp());
    super.onInit();
  }

  // login function
  @override
  login({
    required String email,
    required String password,
  }) {
    isLoading(true);
    DioHelper.postData(
      url: ApiConstants.loginPath,
      data: {
        "email": email,
        "password": password,
      },
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) async {
      // Successful API Call
      pToken = value.data['data']['token'];
      // After login success , save token and user id to shared pref
      Map<String, dynamic> decodedToken = JwtDecoder.decode(pToken);
      isLoading(false);
      pUserId = decodedToken['id'];
      //homeLayoutController.getAllItems();
      //homeLayoutController.getCustomerInfo();
      CacheHelper.savaData(key: AppStringsEn.tokenKey, value: pToken);
      SecureStorage.write(key: AppStringsEn.userIdKey, value: pUserId).then(
        (_) {
          return Get.offNamed(
            AppRoutes.homeLayoutRoute,
          );
        },
      );

      // if (decodedToken['userType'] == 'customer') {
      //   Get.offAllNamed(AppRoutes.homeLayoutRoute);
      // } else {
      //   Get.offNamed(AppRoutes.notAuthorizedRoute);
      // }
    }).catchError((error) {
      isLoading(false);
    });
  }

  @override
  changePasswordVisibility() {
    secure = !secure;
    suffixIcon =
        secure ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoutes.forgotPasswordRoute);
  }

  //---- Remember me logic ----//
  @override
  rememberMeMethod(bool? value,
      {required String email, required String password}) async {
    if (value != null) checkValue = value;
    if (value == true) {
      await SecureStorage.write(
          key: AppStringsEn.rememberMeKey, value: value.toString());
      SecureStorage.write(key: AppStringsEn.userEmailKey, value: email);
      SecureStorage.write(key: AppStringsEn.userPasswordKey, value: password);
    }
    update();
  }

  //--- Log out method ---//
  @override
  logOut() async {
    await CacheHelper.removeData(key: AppStringsEn.tokenKey);
    Get.offNamedUntil(AppRoutes.loginRoute, (route) => false);
    SecureStorage.deleteData(key: AppStringsEn.userIdKey);
    CacheHelper.removeData(key: AppStringsEn.currentIndexKey);
    pUserId = '';
    currentIndex = 0;
    pToken = '';
    userName = '';
    //isManager = false;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
