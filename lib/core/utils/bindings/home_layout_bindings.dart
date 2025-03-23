import 'package:csm_app/controllers/assets/assets_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:get/get.dart';
import '../../../controllers/approvals/approvals_controller.dart';
import '../../../controllers/contracts/contracts_controller.dart';
import '../../../controllers/home/home_layout_controller.dart';

class LayoutBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(HomeLayoutControllerImp());
    Get.put(OpenTicketsControllerImp());
    Get.put(AssetsControllerImp());
    Get.put(ContractsControllerImp());
    Get.lazyPut(() => ApprovalsControllerImp());
  }
}
