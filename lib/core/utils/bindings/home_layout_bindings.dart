import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:get/get.dart';
import '../../../controllers/approvals/approvals_controller.dart';

class LayoutBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(HomeLayoutControllerImp(), permanent: false);
    Get.put(OpenTicketsControllerImp(), permanent: false);
    Get.put(ApprovalsControllerImp(), permanent: false);
  }
}
