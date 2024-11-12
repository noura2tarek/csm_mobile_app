import 'package:csm_app/controllers/knowledge_base/knowledge_details_controller.dart';
import 'package:get/get.dart';

class KnowledgeDetailsBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(KnowledgeDetailsControllerImp(), permanent: false);
  }
}