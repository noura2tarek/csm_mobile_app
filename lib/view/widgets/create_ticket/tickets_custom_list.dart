import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_container.dart';
import 'package:flutter/material.dart';

class TicketsCustomList extends StatelessWidget {
  const TicketsCustomList({
    super.key,
    required this.beforeDate,
    required this.widthStatusContainer,
    required this.onTab, required this.itemCount, required this.model,
  });


  final String beforeDate;
  final double widthStatusContainer;
  final void Function() onTab;
  final int itemCount;
  final TicketData model;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10.0, vertical: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return TicketContainer(
            model: model,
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
