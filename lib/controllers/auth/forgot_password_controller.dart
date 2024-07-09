import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../core/utils/app_routes.dart';

abstract class ForgotPasswordController extends GetxController {
  checkMail();
  goToVerifyCode();


}

class ForgotPasswordControllerImp extends ForgotPasswordController{
  late TextEditingController emailController;


  @override
  void onInit() {
    emailController = TextEditingController();
    super.onInit();
  }


  @override
  checkMail() {

  }




  @override
  goToVerifyCode() {
   Get.offNamed(AppRoutes.verifyCodeRoute);
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}