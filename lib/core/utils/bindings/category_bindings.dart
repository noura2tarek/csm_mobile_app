import 'package:csm_app/controllers/category/category_controller.dart';
import 'package:get/get.dart';

class CategoryBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(CategoryControllerImp(), permanent: false); //edit true
  }
}