import 'package:csm_app/controllers/create_request/create_request_controller.dart';
import 'package:get/get.dart';

class RequestBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(CreateRequestControllerImp(), permanent: false);
  }
}
