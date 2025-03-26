/*------------ Approvals list widget ------------*/
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/approvals/approvals_controller.dart';
import '../../../data/models/tickets_model.dart';
import '../create_ticket/ticket_container.dart';

class ApprovalsListD extends StatelessWidget {
  const ApprovalsListD({
    super.key,
    required this.approvalsList,
    required this.controller,
    this.scrollDirection = Axis.vertical,
  });

  final List<TicketData> approvalsList;
  final ApprovalsControllerImp controller;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      itemBuilder: (context, index) {
        TicketData item = approvalsList[index];
        return TicketContainer(
          ticketType: item.ticketType,
          digitalItemName: item.digitalCatalogItem,
          createdFrom: item.createdFrom,
          status: item.status,
          description: item.description,
          summary: item.summary,
          guiId: item.guiId,
          openedDate: item.openedDate,
          beforeDate: '17'.tr,
          onTab: () {
            // go to Approval details
            controller.goToApprovalDetails(
              guiId: item.guiId ?? '',
              id: item.id ?? '',
            );
          },
        );
      },
      itemCount: (scrollDirection == Axis.horizontal)
          ? (approvalsList.length >= 4)
              ? (approvalsList.length * 0.5).round()
              : approvalsList.length
          : approvalsList.length,
      separatorBuilder: (context, index) {
        double height = 0;
        double width = 0;
        if (scrollDirection == Axis.horizontal) {
          width = 7;
        } else {
          height = 1;
        }
        return SizedBox(
          width: width,
          height: height,
        );
      },
    );
  }
}
