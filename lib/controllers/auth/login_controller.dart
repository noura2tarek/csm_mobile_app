import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';

abstract class LoginController extends GetxController {
  login();
  goToForgetPassword();
  changePassword1Visibility();
  rememberMeMethod(bool? value);

}

class LoginControllerImp extends LoginController {
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  IconData suffixIcon = Icons.visibility_outlined;
  bool obsecure = true;
  bool check = true;

  @override
  void onInit() {
    userNameController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  login() {
    // login function

    // after login success , save key to shared pref

    // nav to home
    Get.offNamed(AppRoutes.homeLayoutRoute);
  }

  @override
  changePassword1Visibility() {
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
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }


}
