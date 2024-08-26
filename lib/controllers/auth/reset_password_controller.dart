import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/view/widgets/default_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';

abstract class ResetPasswordController extends GetxController {
  // reset method //
  resetPassword({required String password, required String confirmPassword});
  changePassword1Visibility();
  changePassword2Visibility();
}

class ResetPasswordControllerImp extends ResetPasswordController {
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  IconData suffixIcon1 = Icons.visibility_outlined;
  IconData suffixIcon2 = Icons.visibility_outlined;
  bool obsecure1 = true;
  bool obsecure2 = true;
  late LocaleController localeController;
  late String email;

  @override
  void onInit() {
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    localeController = Get.find();
    email = Get.arguments['email'];
    super.onInit();
  }

  @override
  resetPassword({required String password, required String confirmPassword}) {
    DioHelper.patchData(
        url: ApiConstants.resetPasswordApi,
        // get token from public variables
        token: pToken,
        lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
        data: {
          "password": password,
          "confirmPassword": confirmPassword,
          "email": email,
        }).then((value) {
       //print("reset password successfully");
       // show snack bar after success
      defaultSnackbar(value);
      update();
      // after finish go to success reset password screen
      Get.offNamed(AppRoutes.successResetPasswordRoute);
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  changePassword1Visibility() {
    obsecure1 = !obsecure1;
    suffixIcon1 =
        obsecure1 ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  changePassword2Visibility() {
    obsecure2 = !obsecure2;
    suffixIcon2 =
        obsecure2 ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    update();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
