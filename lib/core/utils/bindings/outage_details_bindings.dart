import 'package:csm_app/controllers/outage/outage_det_controller.dart';
import 'package:get/get.dart';

class OutageDetailsBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(OutageDetailsControllerImp(), permanent: false);
  }
}