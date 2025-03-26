import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';
import '../../../data/models/tickets_model.dart';
import '../create_ticket/ticket_container.dart';

/*---------- Open tickets list widget ----------*/

class OpenTicketsList extends StatelessWidget {
  const OpenTicketsList({
    super.key,
    required this.ticketsList,
    required this.controller,
    this.scrollDirection = Axis.vertical,
  });

  final List<TicketData> ticketsList;
  final OpenTicketsControllerImp controller;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      itemBuilder: (context, index) {
        TicketData ticket = ticketsList[index];
        return TicketContainer(
          ticketType: ticket.ticketType,
          digitalItemName: ticket.digitalCatalogItem,
          createdFrom: ticket.createdFrom,
          status: ticket.status,
          description: ticket.description,
          summary: ticket.summary,
          guiId: ticket.guiId,
          openedDate: ticket.openedDate,
          beforeDate: '17'.tr,
          onTab: () {
            controller.goToTicketDetails(
              guiId: ticket.guiId,
              id: ticket.id,
              ticketType: ticket.ticketType,
            );
          },
        );
      },
      itemCount: (scrollDirection == Axis.horizontal)
          ? (ticketsList.length >= 4)
              ? (ticketsList.length * 0.5).round()
              : ticketsList.length
          : ticketsList.length,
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
