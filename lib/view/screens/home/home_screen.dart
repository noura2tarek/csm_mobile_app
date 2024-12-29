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
import '../../../data/data_source/static/values/values.dart';
import '../../widgets/container_divider.dart';
import '../../widgets/home/approvals_horizontal_list.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/home/custom_row.dart';
import '../../widgets/home/tickets_List_h.dart';
import '../../widgets/open_tickets/empty_open_tickets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp hController = Get.put(HomeControllerImp());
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
          const SizedBox(height: 25.0),
          const ContainerDivider(height: 14.0),
          const SizedBox(height: 25.0),
          /* ------------ My open Tickets & view all Texts ----------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<OpenTicketsControllerImp>(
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
            child: GetBuilder<OpenTicketsControllerImp>(
              builder: (controller) {
                List<TicketData> ticketsList = [];
                if (controller.ticketsList.isNotEmpty) {
                  ticketsList = controller.ticketsList;
                }
                return ConditionalBuilder(
                  condition:
                      ticketsList.isNotEmpty || controller.openTicketsLoading,
                  builder: (context) {
                    // Check it user is manager or not , if not the list will be vertical
                    return GetBuilder<HomeLayoutControllerImp>(
                      builder: (hLayoutController) => ConditionalBuilder(
                        condition: hLayoutController.isManagerV,
                        builder: (context) => Skeletonizer(
                          enabled: controller.openTicketsLoading,
                          child: SizedBox(
                            height: Get.height * 0.19,
                            child: TicketsListFilled(
                              ticketsList: controller.openTicketsLoading
                                  ? dummyTicketData
                                  : ticketsList,
                              controller: controller,
                              scrollDirection: Axis.horizontal,
                            ),
                          ),
                        ),
                        fallback: (context) => Skeletonizer(
                          enabled: controller.openTicketsLoading,
                          child: TicketsListFilled(
                            physics: const NeverScrollableScrollPhysics(),
                            ticketsList: controller.openTicketsLoading
                                ? dummyTicketData
                                : ticketsList,
                            controller: controller,
                            scrollDirection: Axis.vertical,
                          ),
                        ),
                      ),
                    );
                  },
                  fallback: (context) {
                    Future.delayed(const Duration(seconds: 3), () {});
                    return const EmptyOpenTickets();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 25.0),
          const ContainerDivider(height: 14.0),
          const SizedBox(height: 25.0),
          /* ------------ My Approvals & view all Texts ----------- */
          GetBuilder<HomeLayoutControllerImp>(
            builder: (hLayoutController) => Visibility(
              visible: hLayoutController.isManagerV || isManager,
              child: Padding(
                padding:
                    const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                child: GetBuilder<ApprovalsControllerImp>(
                  builder: (controller) => CustomRow(
                    listLength: controller.approvalsList.length,
                    title: '18'.tr,
                    onPressed: () => hController.goToMyApprovals(),
                  ),
                ),
              ),
            ),
          ),
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) => Visibility(
              visible: controller.isManagerV || isManager,
              child: const SizedBox(height: 10.0),
            ),
          ),
          /* ----------- List horizontal of my Approvals ---------- */
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) => Visibility(
              visible: controller.isManagerV || isManager,
              child: Padding(
                padding:
                    const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                child: GetBuilder<ApprovalsControllerImp>(
                  init: ApprovalsControllerImp(),
                  builder: (controller) {
                    List<TicketData> approvalsList = [];
                    if (controller.approvalsList.isNotEmpty) {
                      approvalsList = controller.approvalsList;
                    }
                    return ConditionalBuilder(
                      condition: approvalsList.isNotEmpty ||
                          controller.approvalsLoading,
                      builder: (context) => SizedBox(
                        height: Get.height * 0.19,
                        child: Skeletonizer(
                          enabled: controller.approvalsLoading,
                          child: ApprovalsHorizontalList(
                            approvalsList: controller.approvalsLoading
                                ? dummyTicketData
                                : approvalsList,
                            controller: controller,
                          ),
                        ),
                      ),
                      fallback: (context) {
                        Future.delayed(const Duration(seconds: 3), () {});
                        return const EmptyApprovals();
                      },
                    );
                  },
                ),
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
