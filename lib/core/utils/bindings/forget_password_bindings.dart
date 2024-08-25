import 'package:get/get.dart';
import '../../../controllers/auth/forgot_password_controller.dart';

class ForgetPasswordBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ForgotPasswordControllerImp(), permanent: false);
  }
}
