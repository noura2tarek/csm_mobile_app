import 'package:csm_app/controllers/search/search_controller.dart';
import 'package:get/get.dart';

class SearchBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(SearchControllerImp(), permanent: false);
  }
}