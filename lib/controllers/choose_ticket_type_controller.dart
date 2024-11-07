import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';

abstract class ChooseTicketTypeController extends GetxController {
  goToSelectCategory();

  onContainerTab({required String identifier});
}

class ChooseTicketTypeControllerImp extends ChooseTicketTypeController {
  bool request = true;

  @override
  goToSelectCategory() {
    // send request variable to method
    // nav to select category screen
    Get.offNamed(AppRoutes.selectCategoryRoute);
  }

  @override
  onContainerTab({required String identifier}) {
    // delete toggle option
    if (identifier == 'request') {
      request = true;
    } else {
      request = false;
    }
    update();
  }
}
