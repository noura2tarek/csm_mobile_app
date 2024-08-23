import 'package:csm_app/controllers/category/sub_category_controller.dart';
import 'package:get/get.dart';

class SubCategoryBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(SubCategoryControllerImp(), permanent: false);
  }
}
