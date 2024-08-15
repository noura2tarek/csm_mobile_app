import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../create_ticket/empty_tickets.dart';

class EmptyOpenTickets extends StatelessWidget {
  const EmptyOpenTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyTickets(
      text: '101'.tr,
    );
  }
}
