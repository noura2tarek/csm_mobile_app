import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/ticket_details/details_custom_row.dart';

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*----------- App Bar ----------*/
      appBar: CustomAppBar(
        title: '21'.tr, // make it dynamic (ticket title)
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /*----------- Ticket Details column ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: TicketColumn(
                ticketId: AppStringsEn.randomId,
                // arabic same as english
                ticketStatus: '16'.tr,
                title: '21'.tr,
                date: AppStringsEn.randomDate,
                // arabic same as english
                beforeDate: '18'.tr,
                widthStatusContainer: 84.0,
              ),
            ),
            const MyDivider(),
            /*----------- First Row details ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: '44'.tr,
                text2: '45'.tr,
                text3: '46'.tr,
                text4: '47'.tr,
                text5: '48'.tr,
                text6: '30'.tr,
                text7: '49'.tr,
                text8: AppStringsEn.randomDate,
              ),
            ),
            const MyDivider(),
            /*----------- Second Row (Assignee) details ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: '50'.tr,
                text2: '51'.tr,
                text3: '52'.tr,
                text4: '53'.tr,
                text5: '54'.tr,
                text6: AppStringsEn.gamalUser,
                // arabic same as english
                text7: AppStringsEn.userPhone,
                // arabic same as english
                text8: AppStringsEn.userEmail, // arabic same as english
              ),
            ),
            // add note
          ],
        ),
      ),
    );
  }
}
