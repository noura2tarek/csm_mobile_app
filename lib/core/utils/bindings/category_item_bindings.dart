import 'package:csm_app/controllers/category/category_item_controller.dart';
import 'package:get/get.dart';

class CategoryItemBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(CategoryItemControllerImp(), permanent: false);
  }
}
