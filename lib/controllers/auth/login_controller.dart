import 'dart:developer';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/login_model.dart';

abstract class LoginController extends GetxController {
  // login method //
  login({
    required String email,
    required String password,
  });

  // change password visibility //
  changePasswordVisibility();
  rememberMeMethod(bool? value);
  goToForgetPassword();
  // log out //
  logOut();
}

class LoginControllerImp extends LoginController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late LocaleController localeController;
  IconData suffixIcon = Icons.visibility_outlined;
  bool obsecure = true;
  bool check = false;
  String? loginToken;
  late LoginModel loginModel;
  Rx<bool> isLoading = false.obs;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    localeController = Get.find();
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
    ).then((value) {
      // successful API Call
      loginModel = LoginModel.fromJson(value.data);
      pToken = loginModel.data!.token;
      log("login success with token : $pToken");
      // After login success , save key to shared pref
      Map<String, dynamic> decodedToken = JwtDecoder.decode(pToken);
      isLoading(false);
      if (decodedToken["userType"] == "customer") {
        pUserId = decodedToken['id'];
        log("customer");
        CacheHelper.savaData(key: 'token', value: pToken).then((value) {
          CacheHelper.savaData(key: 'userId', value: pUserId).then((value) {
            return Get.offAllNamed(AppRoutes.homeLayoutRoute);
          });
        });
      } else {
        log("not customer");
        Get.offNamed(AppRoutes.notAuthorizedRoute);
      }
    }).catchError((error) {
      isLoading(false);
      log(error.toString());
    });
  }

  @override
  changePasswordVisibility() {
    obsecure = !obsecure;
    suffixIcon =
        obsecure ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoutes.forgotPasswordRoute); // off named
  }

  @override
  rememberMeMethod(bool? value) {
    if (value != null) check = value;
    update();
  }

  @override
  logOut() {
    CacheHelper.removeData(key: "token").then((value) {
      CacheHelper.removeData(key: "currentIndex").then((value) {
        currentIndex = 0;
        HomeLayoutControllerImp().onDelete;
        Get.offAllNamed(AppRoutes.loginRoute);
      });
    }).catchError((error) {
      log(error.toString());
    });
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
