import 'package:csm_app/view/widgets/create_ticket/tickets_custom_list.dart';
import 'package:flutter/material.dart';
import '../custom_appBar.dart';

class CustomTicketsScaffold extends StatelessWidget {
  const CustomTicketsScaffold({
    super.key,
    required this.pageTitle,
    required this.beforeDate,
    required this.widthStatusContainer,
    required this.onTab,
    required this.itemCount,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
    this.createdFrom,
    this.digitalItemName,
    required this.ticketType,
  });

  final String pageTitle;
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
    return Scaffold(
      appBar: CustomAppBar(
        title: pageTitle,
      ),
      body: TicketsCustomList(
        ticketType: ticketType,
        digitalItemName: digitalItemName,
        createdFrom: createdFrom,
        openedDate: openedDate,
        status: status,
        description: description,
        guiId: guiId,
        itemCount: itemCount,
        beforeDate: beforeDate,
        widthStatusContainer: widthStatusContainer,
        onTab: onTab,
      ),
    );
  }
}
