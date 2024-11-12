import 'package:get/get.dart';
import '../../../controllers/search/search_ticket_controller.dart';

class SearchBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(SearchControllerImp(), permanent: false);
  }
}