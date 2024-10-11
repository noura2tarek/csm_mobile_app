import 'package:get/get.dart';
import '../../../controllers/quick_ticket/quick_ticket_controller.dart';

class QuickTicketBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(QuickTicketControllerImp(), permanent: false);
  }
}
