import 'package:get/get.dart';
import '../../../controllers/auth/success_reset_password_controller.dart';

class SuccessResetBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(SuccessResetPasswordControllerImp(), permanent: false);
  }
}
