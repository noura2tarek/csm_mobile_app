import 'package:csm_app/controllers/privacy_controller.dart';
import 'package:get/get.dart';

class PrivacyBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(PrivacyPolicyControllerImp(), permanent: true);
  }
}
