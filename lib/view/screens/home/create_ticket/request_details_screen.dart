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
        title: '21'.tr,  // make it dynamic (ticket title)
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /*----------- Ticket Details column ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.all(23.0),
              child: TicketColumn(
                ticketId: AppStringsEn.randomId,
                ticketStatus: '16'.tr,
                title: '21'.tr,
                date: AppStringsEn.randomDate,
                beforeDate: '18'.tr,
                widthStatusContainer: 84.0,
              ),
            ),
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 17.0),
              child: MyDivider(),
            ),
            /*----------- First Row details ----------*/
            const Padding(
              padding: EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: "Status Reason",
                text2: "Ticket Type",
                text3: "Priority",
                text4: "Expected Resolution",
                text5: "Vendor Information",
                text6: "Request",
                text7: "Critical",
                text8: "14-Feb-2021, 21:35",
              ),
            ),
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 17.0),
              child: MyDivider(),
            ),
            /*----------- Second Row (Assignee) details ----------*/
            const Padding(
              padding: EdgeInsetsDirectional.all(23.0),
              child: DetailsCustomRow(
                text1: "Assigned Group",
                text2: "Assignee",
                text3: "Assignee Phone",
                text4: "Assignee Email",
                text5: "Service Desk",
                text6: "Gamal Hosny",
                text7:  "010111111197",
                text8: "username@gmail.com",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
