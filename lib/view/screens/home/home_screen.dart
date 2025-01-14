import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/home/home_controller.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../controllers/home/home_layout_controller.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';
import '../../../data/data_source/static/lists/lists.dart';
import '../../widgets/container_divider.dart';
import '../../widgets/home/approvals_horizontal_list.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/home/custom_row.dart';
import '../../widgets/home/tickets_list_h.dart';
import '../../widgets/open_tickets/empty_open_tickets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp hController =
        Get.put(HomeControllerImp(), permanent: false);
    ApprovalsControllerImp approvalsController =
        Get.find<ApprovalsControllerImp>();
    HomeLayoutControllerImp homeLayoutController =
        Get.find<HomeLayoutControllerImp>();
    OpenTicketsControllerImp openTicketsController =
        Get.find<OpenTicketsControllerImp>();
    return RefreshIndicator(
      onRefresh: hController.onRefresh,
      child: ListView(
        children: [
          /* ----------- Choose create ticket, quick ticket or knowledge. row ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 21.0, top: 21.0),
            child: Row(
              children: [
                CustomColumn(
                  onTab: () {
                    hController.goToChooseTicketType();
                  },
                  imageLink: Assets.imagesRequestIcon,
                  text: '11'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    hController.goToQuickTicket();
                  },
                  imageLink: Assets.imagesIncidentIcon,
                  text: '12'.tr,
                ),
                const SizedBox(
                  width: 15.0,
                ),
                CustomColumn(
                  onTab: () {
                    hController.goToKnowledgeBase();
                  },
                  imageLink: Assets.imagesBook,
                  text: '13'.tr,
                ),
              ],
            ),
          ),
          // Container divider //
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.0),
            child: const ContainerDivider(height: 14.0),
          ),
          /* ------------ My open Tickets & view all Texts ----------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetX<OpenTicketsControllerImp>(
              builder: (controller) => CustomRow(
                title: '14'.tr,
                onPressed: () {
                  hController.goToMyOpenTickets();
                },
                listLength: controller.ticketsList.length,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          /* ----------- list view horizontal of my open tickets ---------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: Obx(
              () {
                List<TicketData> ticketsList = [];
                if (openTicketsController.ticketsList.isNotEmpty) {
                  ticketsList = openTicketsController.ticketsList;
                }
                return ConditionalBuilder(
                  condition: ticketsList.isNotEmpty ||
                      openTicketsController.openTicketsLoading.value,
                  builder: (context) {
                    // Check it user is manager or not , if not the list will be vertical
                    return ConditionalBuilder(
                      condition: homeLayoutController.isManagerV.value,
                      builder: (context) => Skeletonizer(
                        enabled: openTicketsController.openTicketsLoading.value,
                        child: SizedBox(
                          height: Get.height * 0.19,
                          child: TicketsListFilled(
                            ticketsList: openTicketsController
                                        .openTicketsLoading.value &&
                                    ticketsList.isEmpty
                                ? dummyTicketData
                                : ticketsList,
                            controller: openTicketsController,
                            scrollDirection: Axis.horizontal,
                          ),
                        ),
                      ),
                      fallback: (context) => Skeletonizer(
                        enabled: openTicketsController.openTicketsLoading.value,
                        child: TicketsListFilled(
                          physics: const NeverScrollableScrollPhysics(),
                          ticketsList:
                              openTicketsController.openTicketsLoading.value &&
                                      ticketsList.isEmpty
                                  ? dummyTicketData
                                  : ticketsList,
                          controller: openTicketsController,
                          scrollDirection: Axis.vertical,
                        ),
                      ),
                    );
                  },
                  fallback: (context) {
                    Future.delayed(const Duration(milliseconds: 2000));
                    return const EmptyOpenTickets();
                  },
                );
              },
            ),
          ),
          //- Container divider -//
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.0),
            child: const ContainerDivider(height: 14.0),
          ),
          /*------------- My Approvals Section ------------*/
          Obx(
            () => Visibility(
              visible: homeLayoutController.isManagerV.value,
              child: Column(
                children: [
                  /* ---------- My Approvals & view all Texts ------- */
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                    child: CustomRow(
                      listLength: approvalsController.approvalsList.length,
                      title: '18'.tr,
                      onPressed: () => hController.goToMyApprovals(),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  /* ----------- List horizontal of my Approvals ---------- */
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 21.0,
                    ),
                    child: ConditionalBuilder(
                      condition: approvalsController.approvalsList.isNotEmpty ||
                          approvalsController.approvalsLoading.value,
                      builder: (context) => SizedBox(
                        height: Get.height * 0.19,
                        child: Skeletonizer(
                          enabled: approvalsController.approvalsLoading.value,
                          child: ApprovalsHorizontalList(
                            approvalsList: approvalsController
                                        .approvalsLoading.value &&
                                    approvalsController.approvalsList.isEmpty
                                ? dummyTicketData
                                : approvalsController.approvalsList,
                            controller: approvalsController,
                          ),
                        ),
                      ),
                      fallback: (context) {
                        Future.delayed(const Duration(milliseconds: 2000));
                        return const EmptyApprovals();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20.0,
          ),
        ],
      ),
    );
  }
}
