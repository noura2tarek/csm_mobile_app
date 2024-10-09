import 'package:csm_app/view/widgets/create_ticket/tickets_custom_list.dart';
import 'package:flutter/material.dart';
import '../custom_appbar.dart';

class CustomTicketsScaffold extends StatelessWidget {
  const CustomTicketsScaffold({
    super.key,
    required this.pageTitle,
    required this.beforeDate,
    required this.onTab,
    required this.itemCount,
    required this.guiId,
    required this.status,
    required this.description,
    required this.openedDate,
    this.createdFrom,
    this.digitalItemName,
    required this.ticketType,
    required this.summary,
  });

  final String pageTitle;
  final String beforeDate;
  final void Function() onTab;
  final int itemCount;
  final String? guiId;
  final String? status;
  final String? description;
  final String? summary;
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
        summary: summary,
        guiId: guiId,
        itemCount: itemCount,
        beforeDate: beforeDate,
        onTab: onTab,
      ),
    );
  }
}
