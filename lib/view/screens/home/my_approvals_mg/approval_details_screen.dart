import 'package:csm_app/controllers/approvals/approval_details_controller.dart';
import 'package:csm_app/data/models/customer_info_model.dart';
import 'package:csm_app/view/widgets/approvals/reject_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/functions/functions.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../data/models/ticket_details_model.dart';
import '../../../widgets/create_ticket/ticket_column.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/approvals/approve_button.dart';
import '../../../widgets/ticket_details/column_details.dart';
import '../../../widgets/ticket_details/custom_body_text.dart';
import '../../../widgets/ticket_details/custom_text.dart';
import '../../../widgets/ticket_details/details_custom_row.dart';
import '../../../widgets/ticket_details/info_custom_text.dart';

class ApprovalDetailsScreen extends StatelessWidget {
  ApprovalDetailsScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ApprovalDetailsControllerImp>(
      builder: (controller) {
        CustomerInfoModel customerInfoModel = controller.customerInfoModel;
        TicketDetailsData? approvalDetailsData = controller.approvalDetailsData;
        return Scaffold(
          appBar: CustomAppBar(
            title: capitalize(approvalDetailsData?.description ??
                '${approvalDetailsData?.digitalItemName ?? "loading"} ${approvalDetailsData?.ticketType ?? ""}'),
          ),
          body: RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ListView(
              children: [
                /*----------- Ticket need to be approved details ----------*/
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      start: 23.0, top: 23.0, end: 23.0, bottom: 15.0),
                  child: SizedBox(
                    height: Get.height * 0.12,
                    child: TicketColumn(
                      ticketType: approvalDetailsData?.ticketType,
                      digitalItemName: approvalDetailsData?.digitalItemName,
                      isOpenedVisible: true,
                      guiId: approvalDetailsData?.guiId,
                      openedDate: approvalDetailsData?.openedDate,
                      description: approvalDetailsData?.description,
                      status: approvalDetailsData?.status,
                      beforeDate: '17'.tr,
                      widthStatusContainer: 84.0,
                    ),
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
                      ColumnDetails(
                        text1:
                            customerInfoModel.data!.fullName ?? "User name..",
                        text2: customerInfoModel.data!.mobileNumber ??
                            "User name..",
                        text3: customerInfoModel.data!.email ?? "User name..",
                      ),
                    ],
                  ),
                ),
                const MyDivider(),
                /*----------- Description text ----------*/
                CustomText(text: '34'.tr),
                /*----------- Description details ----------*/
                // const InfoCustomText(
                //   text: AppStringsEn.laptopVersion,
                // ),
                // const InfoCustomText(
                //   text: AppStringsEn.processor,
                // ),
                // const InfoCustomText(
                //   text: AppStringsEn.storage,
                // ),
                const Padding(
                  padding: EdgeInsetsDirectional.only(bottom: 15.0),
                  child: InfoCustomText(
                    text: "AppStringsEn.touch",
                  ),
                ),

                const MyDivider(),
                /*----------- Priority text ----------*/
                CustomText(text: '46'.tr),
                /*----------- Priority details ----------*/
                CustomBodyText(
                  text: approvalDetailsData?.priority ?? "priority..",
                ),
                const MyDivider(),
                /*----------- Category text ----------*/
                CustomText(text: '59'.tr),
                /*----------- Category details ----------*/
                CustomBodyText(
                  text: approvalDetailsData?.category ?? "Category..",
                ),
                const MyDivider(),
                /*----------- Assignee details row ----------*/
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      start: 17.0, end: 17.0, top: 10.0),
                  child: DetailsCustomRow(
                    text1: '50'.tr,
                    text2: '51'.tr,
                    text3: '52'.tr,
                    text4: '53'.tr,
                    text5: approvalDetailsData?.assignedGroup ??
                        "Assigned Group..",
                    text6: approvalDetailsData?.assignee ?? "Assignee.",
                    text7: approvalDetailsData?.assigneeMobileNumber ??
                        "Assignee phone..",
                    text8:
                        approvalDetailsData?.assigneeEmail ?? "Assignee email.",
                  ),
                ),
                const SizedBox(
                  height: 20.0,
                ),
                /*--------------- Approve & Reject buttons -------------*/
                Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      /*------------ Approve button ----------*/
                      ApproveButton(
                        onPressed: () {
                          // approve method
                          controller.approve();
                        },
                      ),
                      /*------------ Reject button ----------*/
                      RejectButton(
                        onPressed: () {
                          // show alert dialog
                          Get.defaultDialog(
                            radius: BorderSide.strokeAlignOutside,
                            backgroundColor: AppColors.white,
                            title: '124'.tr,
                            content: Form(
                              key: formKey,
                              child: SizedBox(
                                height: 70.0,
                                child: TextFormField(
                                  controller: controller.rejectReasonController,
                                  validator: (value) {
                                    return '125'.tr;
                                  },
                                  // use controller from approval dt controller
                                  decoration: const InputDecoration(
                                    enabledBorder: UnderlineInputBorder(),
                                    border: UnderlineInputBorder(),
                                    focusedBorder: UnderlineInputBorder(),
                                  ),
                                  keyboardType: TextInputType.text,
                                ),
                              ),
                            ),
                            titleStyle: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w500),
                            contentPadding:
                                const EdgeInsetsDirectional.all(15.0),
                            actions: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // --- cancel --- //
                                  CustomButton(
                                    width: 90.0,
                                    height: 40.0,
                                    textColor: AppColors.black,
                                    bgColor:
                                        AppColors.grey300!.withOpacity(0.6),
                                    buttonText: '43'.tr,
                                    onPressed: () => Get.back(),
                                  ),
                                  const SizedBox(width: 15.0),
                                  //--  reject --- //
                                  CustomButton(
                                    width: 100.0,
                                    height: 40.0,
                                    buttonText: '62'.tr,
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        //reject
                                        controller.reject(
                                          rejectReason: controller
                                              .rejectReasonController.text,
                                        );
                                      }
                                    },
                                    bgColor:
                                        AppColors.primaryColor.withOpacity(0.8),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
