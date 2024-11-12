import 'package:get/get.dart';
import '../../../controllers/knowledge_base/knowledge_base_controller.dart';

class KnowledgeBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(KnowledgeBaseControllerImp(), permanent: true);
  }
}