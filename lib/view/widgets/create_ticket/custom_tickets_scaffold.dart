import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:csm_app/view/widgets/create_ticket/tickets_custom_list.dart';
import 'package:flutter/material.dart';
import '../custom_appBar.dart';

class CustomTicketsScaffold extends StatelessWidget {
  const CustomTicketsScaffold(
      {super.key,
      required this.pageTitle,
      required this.beforeDate,
      required this.widthStatusContainer,
      required this.onTab,
      required this.itemCount,
      required this.model});

  final String pageTitle;
  final String beforeDate;
  final double widthStatusContainer;
  final void Function() onTab;
  final int itemCount;
  final TicketData model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: pageTitle,
      ),
      body: TicketsCustomList(
        model: model,
        itemCount: itemCount,
        beforeDate: beforeDate,
        widthStatusContainer: widthStatusContainer,
        onTab: onTab,
      ),
    );
  }
}
