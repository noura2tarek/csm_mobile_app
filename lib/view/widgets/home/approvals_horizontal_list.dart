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
        return TicketContainer(
          digitalItemName: approvalsList[index].digitalCatalogItem,
          ticketType: approvalsList[index].ticketType,
          createdFrom: approvalsList[index].createdFrom,
          status: approvalsList[index].status,
          description: approvalsList[index].description,
          summary: approvalsList[index].summary,
          openedDate: approvalsList[index].openedDate,
          guiId: approvalsList[index].guiId,
          beforeDate: '17'.tr,
          onTab: () {
            controller.goToApprovalDetails(
              id: approvalsList[index].id ?? "",
              guiId: approvalsList[index].guiId ?? "",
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
