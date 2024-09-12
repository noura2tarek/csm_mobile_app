import 'package:get/get.dart';
import '../../../controllers/approvals/approvals_controller.dart';

class ApprovalsBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ApprovalsControllerImp(), permanent: false);
  }
}
