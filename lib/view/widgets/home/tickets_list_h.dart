import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/open_tickets/open_tickets_controller.dart';
import '../../../data/models/tickets_model.dart';
import '../create_ticket/ticket_container.dart';

/*-------------  Open tickets List widget -------------*/

class TicketsListFilled extends StatelessWidget {
  const TicketsListFilled({
    super.key,
    required this.ticketsList,
    required this.controller,
    this.physics,
  });

  final List<TicketData> ticketsList;
  final OpenTicketsControllerImp controller;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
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
        return const SizedBox(
          width: 7,
        );
      },
      itemCount: (ticketsList.length >= 4)
          ? (ticketsList.length * 0.5).round()
          : ticketsList.length,
    );
  }
}

//-- Ticket Container --//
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
    TicketData ticket = ticketsList[index];
    return TicketContainer(
      digitalItemName: ticket.digitalCatalogItem,
      ticketType: ticket.ticketType,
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
  }
}
