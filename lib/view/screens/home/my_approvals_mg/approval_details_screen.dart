import 'package:csm_app/controllers/approvals/approval_details_controller.dart';
import 'package:csm_app/view/widgets/ticket_details/reject_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/ticket_details/approve_button.dart';
import '../../../widgets/ticket_details/column_details.dart';
import '../../../widgets/ticket_details/custom_body_text.dart';
import '../../../widgets/ticket_details/custom_text.dart';
import '../../../widgets/ticket_details/details_custom_row.dart';
import '../../../widgets/ticket_details/info_custom_text.dart';

class ApprovalDetailsScreen extends StatelessWidget {
  const ApprovalDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        // make it dynamic (ticket title)
        title: '21'.tr,
      ),
      body: GetBuilder<ApprovalDetailsControllerImp>(
        builder: (controller) {
          return ListView(
            children: [
              /*----------- Ticket need to be approved details ----------*/
              // Padding(
              //   padding: const EdgeInsetsDirectional.only(
              //       start: 23.0, top: 23.0, end: 23.0, bottom: 15.0),
              //   child: TicketColumn(
              //     // arabic same as english
              //     ticketId: AppStringsEn.randomId,
              //     ticketStatus: '20'.tr,
              //     title: '21'.tr,
              //     // arabic same as english
              //     date: AppStringsEn.randomDate,
              //     beforeDate: '22'.tr,
              //     widthStatusContainer: 127.0,
              //   ),
              // ),
              const MyDivider(),
              /*----------- Customer Info text ----------*/
              CustomText(text: '55'.tr),
              /*----------- Customer Info Row ----------*/
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 23.0,
                  end: 23.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // first column -- titles
                    ColumnDetails(
                      text1: '56'.tr,
                      text2: '57'.tr,
                      text3: '58'.tr,
                    ),
                    // first column -- details
                    // arabic same as english
                    const ColumnDetails(
                      text1: AppStringsEn.usersPName,
                      text2: AppStringsEn.userPhone,
                      text3: AppStringsEn.userEmail,
                    ),
                  ],
                ),
              ),
              const MyDivider(),
              /*----------- Description text ----------*/
              CustomText(text: '34'.tr),
              /*----------- Description details ----------*/
              // arabic same as english
              // laptop name
              const InfoCustomText(
                text: AppStringsEn.laptopVersion,
              ),
              const InfoCustomText(
                text: AppStringsEn.processor,
              ),
              const InfoCustomText(
                text: AppStringsEn.storage,
              ),
              const Padding(
                padding: EdgeInsetsDirectional.only(bottom: 15.0),
                child: InfoCustomText(
                  text: AppStringsEn.touch,
                ),
              ),

              const MyDivider(),
              /*----------- Priority text ----------*/
              CustomText(text: '46'.tr),
              /*----------- Priority details ----------*/
              CustomBodyText(
                text: '38'.tr,
              ),
              const MyDivider(),
              /*----------- Category text ----------*/
              CustomText(text: '59'.tr),
              /*----------- Category details ----------*/
              CustomBodyText(
                text: '60'.tr,
              ),
              const MyDivider(),
              /*----------- Assignee details row ----------*/
              // arabic same as english
              Padding(
                padding: const EdgeInsetsDirectional.only(
                    start: 17.0, end: 17.0, top: 10.0),
                child: DetailsCustomRow(
                  text1: '50'.tr,
                  text2: '51'.tr,
                  text3: '52'.tr,
                  text4: '53'.tr,
                  text5: '54'.tr,
                  text6: AppStringsEn.gamalUser,
                  text7: AppStringsEn.userPhone,
                  text8: AppStringsEn.userEmail,
                ),
              ),
              /*--------------- Approve & Reject buttons -------------*/
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ApproveButton(
                      onPressed: () {
                        // approve method
                        controller.approve();
                      },
                    ),
                    RejectButton(
                      onPressed: () {
                        // reject method
                        controller.reject(rejectReason: "");
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
