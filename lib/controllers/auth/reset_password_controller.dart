import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/utils/app_routes.dart';

abstract class ResetPasswordController extends GetxController {
  resetPassword();
  goToSuccessReset();
  changePassword1Visibility();
  changePassword2Visibility();

}

class ResetPasswordControllerImp extends ResetPasswordController{
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  IconData suffixIcon1 = Icons.visibility_outlined;
  IconData suffixIcon2 = Icons.visibility_outlined;
  bool obsecure1 = true;
  bool obsecure2 = true;

  @override
  void onInit() {
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    super.onInit();
  }


  @override
  resetPassword() {

  }

  @override
  goToSuccessReset() {
    Get.offNamed(AppRoutes.successResetPasswordRoute);
  }

  @override
  changePassword1Visibility() {
    obsecure1 = !obsecure1;
    suffixIcon1 = obsecure1? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  changePassword2Visibility() {
    obsecure2 = !obsecure2;
    suffixIcon2 = obsecure2? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }



}