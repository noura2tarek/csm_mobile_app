import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:get/get.dart';

class InitialBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(LocaleController(), permanent: true);
  }
}
