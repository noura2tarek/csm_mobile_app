import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/view/widgets/open_tickets/empty_open_tickets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';

abstract class HomeController extends GetxController {
  // abstract methods here
  goToChooseTicketType();
  goToQuickTicket();
  goToKnowledgeBase();
  goToMyOpenTickets();
  goToMyApprovals();
  // on refresh
  Future<void> onRefresh();
}

class HomeControllerImp extends HomeController {
  late OpenTicketsControllerImp openTicketsController;
  late ApprovalsControllerImp approvalsController;

  @override
  void onInit() {
    openTicketsController =
        Get.put(OpenTicketsControllerImp(), permanent: true);
    approvalsController = Get.put(ApprovalsControllerImp(), permanent: true);
    super.onInit();
  }

  @override
  void onReady() {
    print("ready");
    //openTicketsController = Get.find();
    //approvalsController = Get.find();
    super.onReady();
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
// fallback
  Widget fallbackOfEmptyTickets() {
    Widget content = const SizedBox(
      height: 20.0,
      width: 20.0,
    );
    Future.delayed(const Duration(milliseconds: 1600), () {
      content = const EmptyOpenTickets();
      update();
    });
    return content;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    openTicketsController.getOpenTickets();
    approvalsController.getApprovals();
    update();
  }
}
