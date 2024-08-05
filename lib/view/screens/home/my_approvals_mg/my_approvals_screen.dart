import 'package:csm_app/data/models/open_tickets_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../widgets/create_ticket/custom_tickets_scaffold.dart';

class MyApprovalsScreen extends StatelessWidget {
  const MyApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTicketsScaffold(
      pageTitle: '19'.tr,
      model: TicketData(),
      // edit after that with real model
      beforeDate: '22'.tr,
      widthStatusContainer: 127.0,
      itemCount: 5,
      onTab: () {
        // nav to approval details
        Get.toNamed(AppRoutes.approvalDetailsRoute);
      },
    );
  }
}
