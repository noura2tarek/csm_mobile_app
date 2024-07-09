import 'package:csm_app/core/utils/app_styles.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/ticket_details/approve_button.dart';
import '../../../widgets/ticket_details/column_details.dart';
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
      body: ListView(
        children: [
          /*----------- Ticket need to be approved details ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(
                start: 23.0, top: 23.0, end: 23.0, bottom: 15.0),
            child: TicketColumn(
              // arabic same as english
              ticketId: AppStringsEn.randomId,
              ticketStatus: '20'.tr,
              title: '21'.tr,
              // arabic same as english
              date: AppStringsEn.randomDate,
              beforeDate: '22'.tr,
              widthStatusContainer: 127.0,
            ),
          ),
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
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 23.0, bottom: 15.0),
            child: Text(
              '38'.tr,
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          const MyDivider(),
          /*----------- Category text ----------*/
          CustomText(
            text: '59'.tr,
          ),
          /*----------- Category details ----------*/
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 23.0, bottom: 15.0),
            child: Text(
              '60'.tr,
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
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
              // arabic  same as english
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
                  buttonText: '61'.tr,
                  bgColor: AppColors.approveColor,
                  onPressed: () {
                    // approve method
                  },
                ),
                ApproveButton(
                  buttonText: '61'.tr,
                  bgColor: AppColors.redColor,
                  onPressed: () {
                    // reject method
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
