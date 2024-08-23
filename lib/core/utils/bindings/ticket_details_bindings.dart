import 'package:csm_app/controllers/open_tickets/ticket_details_controller.dart';
import 'package:get/get.dart';

class TicketDetailsBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(TicketDetailsControllerImp(), permanent: false);
  }
}
