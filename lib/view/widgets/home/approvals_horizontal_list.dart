import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/approvals/approvals_controller.dart';
import '../../../data/models/tickets_model.dart';
import '../create_ticket/ticket_container.dart';

/*-------------  Approvals List widget -------------*/

class ApprovalsHorizontalList extends StatelessWidget {
  const ApprovalsHorizontalList({
    super.key,
    required this.approvalsList,
    required this.controller,
  });

  final List<TicketData> approvalsList;
  final ApprovalsControllerImp controller;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: approvalsList.length,
      itemBuilder: (context, index) {
        TicketData item = approvalsList[index];
        return TicketContainer(
          digitalItemName: item.digitalCatalogItem,
          ticketType: item.ticketType,
          createdFrom: item.createdFrom,
          status: item.status,
          description: item.description,
          summary: item.summary,
          openedDate: item.openedDate,
          guiId: item.guiId,
          beforeDate: '17'.tr,
          onTab: () {
            controller.goToApprovalDetails(
              id: item.id ?? "",
              guiId: item.guiId ?? "",
            );
          },
        );
      },
      separatorBuilder: (context, index) {
        return const SizedBox(
          width: 7.0,
        );
      },
    );
  }
}
