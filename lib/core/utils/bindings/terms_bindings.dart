import 'package:csm_app/controllers/terms_conditions_controller.dart';
import 'package:get/get.dart';

class TermsBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(TermsAndConditionsControllerImp(), permanent: true);
  }
}
