import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';

abstract class ChooseTicketTypeController extends GetxController {
  goToSelectCategory();
  onContainerTab();
}

class ChooseTicketTypeControllerImp extends ChooseTicketTypeController {
  bool request = true;

  @override
  void onInit() {
    super.onInit();
  }



  @override
  goToSelectCategory() {
    // send request variable to method
    // nav to select category screen
    Get.toNamed(AppRoutes.selectCategoryRoute);

  }

  @override
  onContainerTab() {
    request = !request;
    update();
  }


}
