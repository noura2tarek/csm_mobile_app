import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/approvals/approvals_controller.dart';
import 'package:csm_app/controllers/home_controller.dart';
import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/utils/app_images.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/models/tickets_model.dart';
import 'package:csm_app/view/widgets/approvals/empty_approvals.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';
import '../../../core/utils/app_colors.dart';
import '../../widgets/home/custom_column.dart';
import '../../widgets/create_ticket/ticket_container.dart';
import '../../widgets/home/custom_row.dart';
import '../../widgets/open_tickets/empty_open_tickets.dart';
import '../../widgets/loading_widgets/tikcet_loading_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp hController = Get.put(HomeControllerImp());
    return RefreshIndicator(
      onRefresh: hController.onRefresh,
      child: ListView(
        children: [
          /* ----------- choose create ticket, quick ticket or knowledge. row ---------- */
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
          SizedBox(
            height: 14.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
          ),
          const SizedBox(height: 25.0),
          /* ------------ My open Tickets & view all Texts ----------- */
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
            child: GetBuilder<OpenTicketsControllerImp>(
              builder: (controller) =>
                  CustomRow(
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
                  condition: ticketsList.isNotEmpty,
                  builder: (context) {
                    // Check it user is manager or not , if not the list will be vertical
                    return ConditionalBuilder(
                      condition: isManager,
                      builder: (context) =>
                          SizedBox(
                            height: Get.height * 0.19, //140
                            child: TicketsListFilled(
                              ticketsList: ticketsList,
                              controller: controller,
                              scrollDirection: Axis.horizontal,
                            ),
                          ),
                      fallback: (context) =>
                          TicketsListFilled(
                            physics: const NeverScrollableScrollPhysics(),
                            ticketsList: ticketsList,
                            controller: controller,
                            scrollDirection: Axis.vertical,
                          ),
                    );
                  },
                  fallback: (context) {
                    if (controller.openTicketsLoading) {
                      if (isManager) {
                        return const TicketsLoadingHorizontalWidget();
                      } else if (!isManager) {
                        return const TicketsLoadingVerticalWidget();
                      }
                    }
                    return const EmptyOpenTickets();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 25.0),
          SizedBox(
            height: 14.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
          ),
          const SizedBox(height: 25.0),
          /* ------------ My Approvals & view all Texts ----------- */
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) =>
                Visibility(
                  visible: isManager,
                  child: Padding(
                    padding:
                    const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                    child: GetBuilder<ApprovalsControllerImp>(
                      builder: (controller) =>
                          CustomRow(
                            listLength: controller.approvalsList.length,
                            title: '18'.tr,
                            onPressed: () => hController.goToMyApprovals(),
                          ),
                    ),
                  ),
                ),
          ),
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) =>
                Visibility(
                  visible: isManager,
                  child: const SizedBox(height: 10.0),
                ),
          ),
          /* ----------- List horizontal of my Approvals ---------- */
          GetBuilder<HomeLayoutControllerImp>(
            builder: (controller) =>
                Visibility(
                  visible: isManager,
                  child: Padding(
                    padding:
                    const EdgeInsetsDirectional.symmetric(horizontal: 21.0),
                    child: GetBuilder<ApprovalsControllerImp>(
                      builder: (controller) {
                        List<TicketData> approvalsList = [];
                        if (controller.approvalsList.isNotEmpty) {
                          approvalsList = controller.approvalsList;
                        }
                        return ConditionalBuilder(
                          condition: approvalsList.isNotEmpty,
                          builder: (context) =>
                              SizedBox(
                                height: Get.height * 0.19, //180- 140
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: approvalsList.length,
                                  itemBuilder: (context, index) {
                                    return TicketContainer(
                                      digitalItemName:
                                      approvalsList[index].digitalCatalogItem,
                                      ticketType: approvalsList[index]
                                          .ticketType,
                                      createdFrom: approvalsList[index]
                                          .createdFrom,
                                      status: approvalsList[index].status,
                                      description: approvalsList[index]
                                          .description,
                                      openedDate: approvalsList[index]
                                          .openedDate,
                                      guiId: approvalsList[index].guiId,
                                      beforeDate: '17'.tr,
                                      onTab: () {
                                        controller.goToApprovalDetails(
                                          id: approvalsList[index].id ?? "",
                                          guiId: approvalsList[index].guiId ??
                                              "",
                                        );
                                      },
                                    );
                                  },
                                  separatorBuilder: (context, index) {
                                    return const SizedBox(
                                      width: 7.0,
                                    );
                                  },
                                ),
                              ),
                          fallback: (context) {
                            if (controller.approvalsLoading) {
                              return const TicketsLoadingHorizontalWidget();
                            } else {
                              return const EmptyApprovals();
                            }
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

//------  Filled widgets  -----//
class TicketsListFilled extends StatelessWidget {
  const TicketsListFilled({
    super.key,
    required this.ticketsList,
    required this.controller,
    required this.scrollDirection,
    this.physics,
  });

  final List<TicketData> ticketsList;
  final OpenTicketsControllerImp controller;
  final Axis scrollDirection;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      physics: physics,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return TicketContainerFilled(
          ticketsList: ticketsList,
          index: index,
          controller: controller,
        );
      },
      separatorBuilder: (context, index) {
        double height = 0;
        double width = 0;
        if (scrollDirection == Axis.vertical) {
          height = 5.0;
        } else {
          width = 7.0;
        }
        return SizedBox(
        height: height,
        width: width,
        );
      },
      itemCount: (ticketsList.length >= 4)
          ? (ticketsList.length - 2)
          : ticketsList.length,
    );
  }
}

class TicketContainerFilled extends StatelessWidget {
  const TicketContainerFilled({
    super.key,
    required this.ticketsList,
    required this.index,
    required this.controller,
  });

  final List<TicketData> ticketsList;
  final int index;
  final OpenTicketsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return TicketContainer(
      digitalItemName: ticketsList[index].digitalCatalogItem,
      ticketType: ticketsList[index].ticketType,
      createdFrom: ticketsList[index].createdFrom,
      status: ticketsList[index].status,
      description: ticketsList[index].description,
      guiId: ticketsList[index].guiId,
      openedDate: ticketsList[index].openedDate,
      beforeDate: '17'.tr,
      onTab: () {
        controller.goToTicketDetails(
          guiId: ticketsList[index].guiId,
          id: ticketsList[index].id,
          ticketType: ticketsList[index].ticketType,
        );
      },
    );
  }
}
