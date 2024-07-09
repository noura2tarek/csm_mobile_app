import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';

abstract class SuccessResetPasswordController extends GetxController {
  goToLogin();
}

class SuccessResetPasswordControllerImp extends SuccessResetPasswordController {
  @override
  void onInit() {
    super.onInit();
  }

  @override
  goToLogin() {
    Get.offAllNamed(AppRoutes.loginRoute);
  }
}
