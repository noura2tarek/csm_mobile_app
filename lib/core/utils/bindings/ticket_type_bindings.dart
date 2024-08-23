import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:get/get.dart';

class TicketTypeBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(ChooseTicketTypeControllerImp(), permanent: true);
  }
}
