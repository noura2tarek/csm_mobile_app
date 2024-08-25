import 'package:get/get.dart';
import '../../../controllers/auth/verify_code_controller.dart';

class VerifyCodeBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(VerifyCodeControllerImp(), permanent: false);
  }
}
