import 'package:get/get.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';

class OpenTicketsBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(OpenTicketsControllerImp(), permanent: false);
  }
}
