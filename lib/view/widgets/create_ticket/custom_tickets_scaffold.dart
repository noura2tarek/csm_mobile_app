import 'package:csm_app/view/widgets/create_ticket/tickets_custom_list.dart';
import 'package:flutter/material.dart';
import '../custom_appBar.dart';

class CustomTicketsScaffold extends StatelessWidget {
  const CustomTicketsScaffold(
      {super.key,
      required this.pageTitle,
      required this.ticketStatus,
      required this.ticketId,
      required this.title,
      required this.date,
      required this.beforeDate,
      required this.widthStatusContainer,
      required this.onTab,
      required this.itemCount});

  final String pageTitle;
  final String ticketStatus;
  final String ticketId;
  final String title;
  final String date;
  final String beforeDate;
  final double widthStatusContainer;
  final void Function() onTab;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: pageTitle,
      ),
      body: TicketsCustomList(
        itemCount: itemCount,
        ticketStatus: ticketStatus,
        ticketId: ticketId,
        title: title,
        date: date,
        beforeDate: beforeDate,
        widthStatusContainer: widthStatusContainer,
        onTab: onTab,
      ),
    );
  }
}
