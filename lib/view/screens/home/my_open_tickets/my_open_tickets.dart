import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/create_ticket/custom_tickets_scaffold.dart';

class MyOpenTicketsScreen extends StatelessWidget {
  const MyOpenTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTicketsScaffold(
      pageTitle: '14'.tr,
      ticketStatus: '16'.tr,
      ticketId: AppStringsEn.randomId,
      title: '17'.tr,
      date: AppStringsEn.randomDate,
      beforeDate: '18'.tr,
      widthStatusContainer: 84.0,
      itemCount: 5,
      onTab: () {
        // nav to request ot incident  details
        Get.toNamed(AppRoutes.requestDetailsRoute);
      },
    );
  }
}
