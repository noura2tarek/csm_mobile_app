import 'package:csm_app/view/widgets/create_ticket/ticket_container.dart';
import 'package:flutter/material.dart';

class TicketsCustomList extends StatelessWidget {
  const TicketsCustomList({
    super.key,
    required this.beforeDate,
    required this.widthStatusContainer,
    required this.onTab,
    required this.itemCount,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
    this.createdFrom,
    required this.digitalItemName,
    required this.ticketType,
  });


  final String beforeDate;
  final double widthStatusContainer;
  final void Function() onTab;
  final int itemCount;
  final String? guiId;
  final String? status;
  final String? description;
  final String? openedDate;
  final String? createdFrom;
  final String? digitalItemName;
  final String ticketType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10.0, vertical: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return TicketContainer(
            ticketType: ticketType,
            digitalItemName: digitalItemName,
            createdFrom: createdFrom,
            status: status,
            description: description,
            guiId: guiId,
            openedDate: openedDate,
            beforeDate: beforeDate,
            widthStatusContainer: widthStatusContainer,
            onTab: onTab,
          );
        },
        // change the count according to the list of tickets
        itemCount: itemCount,
      ),
    );
  }
}
