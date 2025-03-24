import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/assets/assets_controller.dart';
import 'package:csm_app/controllers/contracts/contracts_controller.dart';
import 'package:csm_app/controllers/home/home_layout_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';

abstract class HomeController extends GetxController {
  // abstract methods here
  goToChooseTicketType();
  goToQuickTicket();
  goToKnowledgeBase();
  goToMyOpenTickets();
  goToMyApprovals();
  goToMyAssets();
  goToMyContracts();
  // on refresh
  Future<void> onRefresh();
}

class HomeControllerImp extends HomeController {
  late OpenTicketsControllerImp openTicketsController;
  late AssetsControllerImp assetsControllerImp;
  late ContractsControllerImp contractsControllerImp;
  late ApprovalsControllerImp approvalsController;
  late HomeLayoutControllerImp homeLayoutController;

  @override
  void onInit() {
    openTicketsController = Get.find<OpenTicketsControllerImp>();
    assetsControllerImp = Get.find<AssetsControllerImp>();
    contractsControllerImp = Get.find<ContractsControllerImp>();
    approvalsController = Get.find<ApprovalsControllerImp>();
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    super.onInit();
  }

  @override
  goToChooseTicketType() {
    // nav to choose ticket type page
    Get.toNamed(AppRoutes.chooseTicketTypeRoute);
  }

  @override
  goToQuickTicket() {
    // nav to quick ticket page
    Get.toNamed(AppRoutes.quickTicketRoute);
  }

  @override
  goToKnowledgeBase() {
    // nav to knowledge base
    Get.toNamed(AppRoutes.knowledgeBaseRoute);
  }

  @override
  goToMyOpenTickets() {
    // nav to my open tickets page
    Get.toNamed(AppRoutes.myOpenTicketsRoute);
  }

  @override
  goToMyApprovals() {
    // nav to my Approvals page for manager of customer
    Get.toNamed(AppRoutes.myApprovalsRoute);
  }

  // on refresh
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 550));
    openTicketsController.getOpenTickets();
    assetsControllerImp.getUserAssets();
    contractsControllerImp.getUserContracts();
    if (homeLayoutController.isManagerV.value == true) {
      approvalsController.getApprovals();
    }
  }

  @override
  goToMyAssets() {
    // nav to my assets page
    Get.toNamed(AppRoutes.myAssetsRoute);
  }

  @override
  goToMyContracts() {
    // nav to my contracts page
    Get.toNamed(AppRoutes.myContractsRoute);
  }
}
