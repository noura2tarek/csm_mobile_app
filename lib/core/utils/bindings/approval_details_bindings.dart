import 'package:csm_app/controllers/approvals/approval_details_controller.dart';
import 'package:get/get.dart';

class ApprovalDetailsBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ApprovalDetailsControllerImp(), permanent: false);
  }
}
