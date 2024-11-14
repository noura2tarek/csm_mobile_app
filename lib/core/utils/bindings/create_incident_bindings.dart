import 'package:csm_app/controllers/create_incident/create_incident_controller.dart';
import 'package:get/get.dart';

class IncidentBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(CreateIncidentControllerImp(), permanent: false);
  }
}
