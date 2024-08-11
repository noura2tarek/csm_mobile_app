import 'package:get/get.dart';
import '../core/utils/app_routes.dart';

abstract class HomeController extends GetxController {
  // abstract methods here
  goToChooseTicketType();
  goToQuickTicket();
  goToKnowledgeBase();
  goToMyOpenTickets();
  goToMyApprovals();
}

class HomeControllerImp extends HomeController {
  @override
  void onInit() {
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

  @override
  void dispose() {
    super.dispose();
  }
}
