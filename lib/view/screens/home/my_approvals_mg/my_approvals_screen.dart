import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/create_ticket/custom_tickets_scaffold.dart';

class MyApprovalsScreen extends StatelessWidget {
  const MyApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTicketsScaffold(
      pageTitle: '19'.tr,
      ticketStatus: '20'.tr,
      ticketId: AppStringsEn.randomId,
      title: '21'.tr,
      date: AppStringsEn.randomDate,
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
