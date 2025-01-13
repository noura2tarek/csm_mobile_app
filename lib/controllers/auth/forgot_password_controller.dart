import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class ForgotPasswordController extends GetxController {
  checkMail({required String email});
}

class ForgotPasswordControllerImp extends ForgotPasswordController {
  late TextEditingController emailController;
  late LocaleController localeController;

  @override
  void onInit() {
    emailController = TextEditingController();
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

// verify email and sends token to the email to verify
  @override
  checkMail({required String email}) {
    DioHelper.postData(
      url: ApiConstants.forgetPasswordApi,
      //token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      data: {"email": email},
    ).then((v) {
      resetToken = v.data['data']['token'];
      update();
      // After finish go to verify code screen
      Get.offNamedUntil(AppRoutes.verifyCodeRoute, (route) => false,
          arguments: {'email': email});
    }).catchError((error) {});
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
