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
    return TicketContainer(
      digitalItemName: ticketsList[index].digitalCatalogItem,
      ticketType: ticketsList[index].ticketType,
      createdFrom: ticketsList[index].createdFrom,
      status: ticketsList[index].status,
      description: ticketsList[index].description,
      summary: ticketsList[index].summary,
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
