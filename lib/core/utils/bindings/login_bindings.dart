import 'package:csm_app/controllers/auth/login_controller.dart';
import 'package:get/get.dart';

class LoginBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(LoginControllerImp(), permanent: false);
  }
}
