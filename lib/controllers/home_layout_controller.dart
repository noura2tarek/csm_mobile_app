import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:get/get.dart';
import '../core/services/services.dart';
import '../core/utils/app_routes.dart';

abstract class HomeLayoutController extends GetxController {
  // abstract methods here
  // go to search page ()
  goToChatPage();
  changeBottomIndex(int index);
}

class HomeLayoutControllerImp extends HomeLayoutController {
  MyServices services = Get.find();
  int currentIndex = 0;

  @override
  void onInit() {
    super.onInit();
    int? index = services.currentIndex;
    if (index == null) {
      currentIndex = 0;
    } else {
      currentIndex = index;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  goToChatPage() {
    Get.toNamed(AppRoutes.chatFormRoute);
  }

  @override
  changeBottomIndex(int index) {
    currentIndex = index;
    CacheHelper.savaData(key: 'currentIndex', value: index);
    update();

  }
}
