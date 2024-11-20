import 'package:csm_app/controllers/announcement/announcement_det_controller.dart';
import 'package:get/get.dart';

class AnnouncementDetailsBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(AnnouncementDetailsControllerImp(), permanent: false);
  }
}