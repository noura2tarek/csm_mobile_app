import 'package:csm_app/controllers/contact_controller.dart';
import 'package:get/get.dart';

class ContactBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ContactControllerImp(), permanent: true);
  }
}
