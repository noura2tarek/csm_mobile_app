import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';

abstract class ForgotPasswordController extends GetxController {
  checkMail({required String email});
}

class ForgotPasswordControllerImp extends ForgotPasswordController {
  late TextEditingController emailController;
  late LocaleController localeController;

  @override
  void onInit() {
    emailController = TextEditingController();
    localeController = Get.find();
    super.onInit();
  }

// verify email and sends token to the email to verify
  @override
  checkMail({required String email}) {
    DioHelper.postData(
      url: ApiConstants.forgetPasswordApi,
      // get token from public variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      data: {"email": email},
    ).then((v) {
      print(v.data['message']);
      resetToken = v.data['data']['token'];
      print(resetToken);
      update();
      // after finish go to verify code screen
      Get.offNamed(AppRoutes.verifyCodeRoute, arguments: {'email': email});
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
