import 'package:get/get.dart';
import '../../../controllers/issue_controller.dart';

class IssueBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(IssueControllerImp(), permanent: false);
  }
}
