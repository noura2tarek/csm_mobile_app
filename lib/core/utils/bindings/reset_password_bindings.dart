import 'package:get/get.dart';
import '../../../controllers/auth/reset_password_controller.dart';

class ResetPasswordBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ResetPasswordControllerImp(), permanent: false);
  }
}
