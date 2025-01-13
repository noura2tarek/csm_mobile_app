import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../view/widgets/default_snack_bar.dart';

abstract class VerifyCodeController extends GetxController {
  // check the code which user entered correct or not
  checkCode({required String? code});

  // resend code to user email method
  resendCode();

  // continue to reset password screen
  continueM();
}

class VerifyCodeControllerImp extends VerifyCodeController {
  late String verifyCode;
  late String userEmail;
  late LocaleController localeController;

  @override
  void onInit() {
    userEmail = Get.arguments['email'];
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  // Check correct otp code or token
  @override
  checkCode({required String? code}) {
    //compare code with resetToken in global variables
    if (code?.compareTo(resetToken!) == 0) {
      // after check code
      // do nothing , by pressing continue the app will go to next screen
    } else {
      defaultSnackBar(
        message: '142'.tr,
        color: chooseToastColor(ToastStates.ERROR),
      );
    }
  }

  // Continue method
  @override
  continueM() {
    Get.offNamed(
      AppRoutes.resetPasswordRoute,
      arguments: {
        'email': userEmail,
      },
    );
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
    ).then((value) {
      // after finish show snack bar
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      update();
    }).catchError((error) {
      // log(error.toString());
    });
  }
}
