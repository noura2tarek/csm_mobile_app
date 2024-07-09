import 'package:get/get.dart';

import '../../core/utils/app_routes.dart';

abstract class VerifyCodeController extends GetxController {
  checkCode();
  goToResetPassword();
  resendCode();

}

class VerifyCodeControllerImp extends VerifyCodeController{
  late String verifyCode;

  @override
  void onInit() {
    super.onInit();
  }


  @override
  checkCode() {

  }

  @override
  goToResetPassword() {
    Get.offNamed(AppRoutes.resetPasswordRoute);
  }


  @override
  resendCode() {

  }


}