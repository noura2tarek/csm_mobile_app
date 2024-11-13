import 'package:get/get.dart';
import '../../../controllers/knowledge_base/search_kn_controller.dart';

class SearchKnBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(SearchKnControllerImp(), permanent: false);
  }
}
