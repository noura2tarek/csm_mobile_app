import 'dart:developer';
import 'package:get/get.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class VerifyCodeController extends GetxController {
  // check the code which user entered correct or not
  checkCode();
  // resend code to user email method
  resendCode();
}

class VerifyCodeControllerImp extends VerifyCodeController {
  late String verifyCode;
  late String userEmail;
  late LocaleController localeController;

  @override
  void onInit() {
    userEmail = Get.arguments['email'];
    localeController = Get.find();
    super.onInit();
  }

  // Continue method
  // Check correct otp code or token
  @override
  checkCode() {
    // after check code
    // go to reset password screen
    // off named
    Get.offNamed(AppRoutes.resetPasswordRoute, arguments: {
      'email': userEmail,
    });
  }

  // Resend otp code or token
  @override
  resendCode() {
    DioHelper.postData(
      url: ApiConstants.forgetPasswordApi,
      // get token from public variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      data: {"email": userEmail},
    ).then((v) {
      print("check email success");
      // after finish show snack bar
      defaultSnackbar(v);
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
