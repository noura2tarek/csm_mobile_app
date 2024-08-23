import 'package:get/get.dart';
import '../../../controllers/home_controller.dart';

class HomeBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(HomeControllerImp(), permanent: false);
  }
}
