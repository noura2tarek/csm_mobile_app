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
import '../../../widgets/ticket_details/details_custom_row.dart';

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
              ticketId: AppStringsEn.randomId,
              ticketStatus: '20'.tr,
              title: '21'.tr,
              date: AppStringsEn.randomDate,
              beforeDate: '22'.tr,
              widthStatusContainer: 127.0,
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 17.0),
            child: MyDivider(),
          ),
          /*----------- Customer Info text ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(
                start: 23.0, top: 10.0, bottom: 15.0),
            child: Text(
              "Customer Info",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.grey3),
            ),
          ),
          /*----------- Customer Info Row ----------*/
          const Padding(
            padding: EdgeInsetsDirectional.only(
              start: 23.0,
              end: 23.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // first column -- titles
                ColumnDetails(
                  text1: "Name: ",
                  text2: "Phone: ",
                  text3: "Email: ",
                ),
                // first column -- details
                ColumnDetails(
                  text1: "User name",
                  text2: "+0211154555",
                  text3: "noura&mail.com",
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(
                start: 17.0, end: 17.0, bottom: 10.0),
            child: MyDivider(),
          ),
          /*----------- Description text ----------*/
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 23.0, bottom: 15.0),
            child: Text(
              "Description",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.grey3),
            ),
          ),
          /*----------- Description details ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "2019 15” laptop ",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          // laptop name
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "2.6GHz 6-Core Proccessor",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "256GB Storage",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "Touch Bar and Touch ID",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(
                start: 17.0, end: 17.0, bottom: 10.0, top: 15.0),
            child: MyDivider(),
          ),
          /*----------- Priority text ----------*/
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 23.0, bottom: 15.0),
            child: Text(
              "Priority",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.grey3),
            ),
          ),
          /*----------- Priority details ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "HIGH",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(
                start: 17.0, end: 17.0, bottom: 10.0, top: 15.0),
            child: MyDivider(),
          ),
          /*----------- Category text ----------*/
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 23.0, bottom: 15.0),
            child: Text(
              "Category",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.grey3),
            ),
          ),
          /*----------- Category details ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 23.0),
            child: Text(
              "Category name",
              style: AppStyles.poppinsRegularStyle15(color: AppColors.black),
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(
                start: 17.0, end: 17.0, bottom: 10.0, top: 15.0),
            child: MyDivider(),
          ),
          /*----------- Assignee details row ----------*/
          const Padding(
            padding: EdgeInsetsDirectional.only(start: 17.0, end: 17.0),
            child: DetailsCustomRow(
              text1: "Assigned Group",
              text2: "Assignee",
              text3: "Assignee Phone",
              text4: "Assignee Email",
              text5: "Service Desk",
              text6: "Gamal Hosny",
              text7: "010111111197",
              text8: "username@gmail.com",
            ),
          ),
          /*--------------- Approve & Reject buttons -------------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ApproveButton(
                  buttonText: "Approve",
                  bgColor: AppColors.approveColor,
                  onPressed: () {
                    // approve method
                  },
                ),
                ApproveButton(
                  buttonText: "Reject",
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
