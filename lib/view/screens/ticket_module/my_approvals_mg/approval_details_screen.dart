import 'package:csm_app/controllers/approvals/approval_details_controller.dart';
import 'package:csm_app/view/widgets/approvals/reject_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../../../data/models/questions_and_answers_model.dart';
import '../../../../data/models/ticket_details_model.dart';
import '../../../widgets/approvals/cancel_reject_button.dart';
import '../../../widgets/create_ticket/ticket_column.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/my_divider.dart';
import '../../../widgets/approvals/approve_button.dart';
import '../../../widgets/questions_screen/custom_question_column.dart';
import '../../../widgets/ticket_details_widgets/column_details.dart';
import '../../../widgets/ticket_details_widgets/custom_body_text.dart';
import '../../../widgets/ticket_details_widgets/custom_text.dart';
import '../../../widgets/ticket_details_widgets/details_info_row.dart';
import '../../../widgets/ticket_details_widgets/info_custom_text.dart';

class ApprovalDetailsScreen extends StatelessWidget {
  const ApprovalDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '144'.tr,
      ),
      body: GetBuilder<ApprovalDetailsControllerImp>(
        builder: (controller) {
          TicketDetailsData? approvalDetailsData;
          if (controller.approvalDetailsData != null) {
            approvalDetailsData = controller.approvalDetailsData;
          } else {
            approvalDetailsData = dummyTicketDetails;
          }
          String description = approvalDetailsData?.description ?? "";
          String summary = approvalDetailsData?.summary ?? "";
          List<QuestionDetailsData> questionsAndAnswersList = [];
          // questions text list
          List<String> questions = [];
          //answers controllers
          List<TextEditingController> controllersList =
              controller.controllersList;

          questionsAndAnswersList = controller.questionsAndAnswersList ?? [];
          for (var element in questionsAndAnswersList) {
            String question = element.question ?? "";
            controllersList.add(TextEditingController());
            if (question.isNotEmpty) {
              questions.add(question);
            }
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ListView(
              children: [
                Skeletonizer(
                  enabled: controller.isLoading,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /*----------- Ticket need to be approved details ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                            start: 23.0, top: 23.0, end: 23.0, bottom: 15.0),
                        child: SizedBox(
                          height: Get.height * 0.12,
                          child: TicketColumn(
                            ticketType: approvalDetailsData?.ticketType,
                            digitalItemName:
                                approvalDetailsData?.digitalItemName,
                            isOpenedVisible: true,
                            beforeDate: '17'.tr,
                            guiId: approvalDetailsData?.guiId,
                            description: description,
                            summary: summary,
                            status: approvalDetailsData?.status,
                            openedDate: approvalDetailsData?.openedDate,
                          ),
                        ),
                      ),
                      const MyDivider(),
                      /*----------- Customer Info text ----------*/
                      CustomText(text: '55'.tr),
                      /*----------- Customer Info Row ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 23.0,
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
                            ColumnDetails(
                              text1: approvalDetailsData?.customer ?? "NA",
                              text2:
                                  approvalDetailsData?.userMobileNumber ?? "NA",
                              text3: approvalDetailsData?.userEmail ?? "NA",
                            ),
                          ],
                        ),
                      ),
                      const MyDivider(),
                      /*----------- D - Summary text ----------*/
                      if (summary.isNotEmpty) CustomText(text: '151'.tr),
                      /*----------- Summary details ----------*/
                      if (summary.isNotEmpty)
                        Padding(
                          padding:
                              const EdgeInsetsDirectional.only(bottom: 15.0),
                          child: InfoCustomText(
                            text: summary,
                          ),
                        ),
                      // Questions and answers of the item request (text) //
                      if (questionsAndAnswersList.isNotEmpty)
                        CustomText(
                          bottomPadding: 0.0,
                          text: '150'.tr,
                        ),
                      /*----------- Questions and answers list ----------*/
                      if (questionsAndAnswersList.isNotEmpty)
                        Padding(
                          padding:
                              const EdgeInsetsDirectional.only(bottom: 15.0),
                          child: QuestionsAndAnswersList(
                            questionsAndAnswersList: questionsAndAnswersList,
                            controllersList: controllersList,
                            questions: questions,
                          ),
                        ),
                      if (questionsAndAnswersList.isNotEmpty ||
                          summary.isNotEmpty)
                        const MyDivider(),
                      /*----------- Priority text ----------*/
                      CustomText(text: '46'.tr, topPadding: 0.0),
                      /*----------- Priority details ----------*/
                      CustomBodyText(
                        text: approvalDetailsData?.priority ?? "NA",
                      ),
                      const MyDivider(),
                      /*----------- Category text ----------*/
                      CustomText(text: '59'.tr),
                      /*----------- Category details ----------*/
                      CustomBodyText(
                        text: approvalDetailsData?.category ?? "NA",
                      ),
                      const MyDivider(),
                      /*----------- Assignee details row ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                            start: 17.0, end: 17.0, top: 10.0),
                        child: DetailsInfoRow(
                          text1: '50'.tr,
                          text2: '51'.tr,
                          text3: '52'.tr,
                          text4: '53'.tr,
                          text5: approvalDetailsData?.assignedGroup ?? "NA",
                          text6: approvalDetailsData?.assignee ?? "NA",
                          text7:
                              approvalDetailsData?.assigneeMobileNumber ?? "NA",
                          text8: approvalDetailsData?.assigneeEmail ?? "NA",
                        ),
                      ),
                    ],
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
                          // show alert dialog to enter reject reason
                          Get.defaultDialog(
                            radius: BorderSide.strokeAlignOutside,
                            backgroundColor: AppColors.white,
                            title: '124'.tr,
                            content: SizedBox(
                              height: 70.0,
                              child: TextFormField(
                                controller: controller.rejectReasonController,
                                validator: (value) {
                                  if (value!.trim().isEmpty) {
                                    return '125'.tr;
                                  }
                                  return null;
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
                                  const CancelRejectButton(),
                                  const SizedBox(width: 15.0),
                                  //--  reject --- //
                                  CustomButton(
                                    width: 100.0,
                                    height: 40.0,
                                    buttonText: '62'.tr,
                                    onPressed: () {
                                      // The user can enter reject reason or not
                                      // reject method
                                      controller.reject(
                                        rejectReason: controller
                                            .rejectReasonController.text,
                                      );
                                    },
                                    bgColor: AppColors.primaryColor,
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
          );
        },
      ),
    );
  }
}

/////////////////////////////////////////////
/*----------- Questions and answers list view ----------*/
class QuestionsAndAnswersList extends StatelessWidget {
  const QuestionsAndAnswersList({
    super.key,
    required this.questionsAndAnswersList,
    required this.controllersList,
    required this.questions,
  });

  final List<QuestionDetailsData> questionsAndAnswersList;
  final List<TextEditingController> controllersList;
  final List<String> questions;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: questionsAndAnswersList.length,
      itemBuilder: (context, index) {
        controllersList[index].text =
            questionsAndAnswersList[index].answer ?? "";
        return CustomQuestionColumn(
          fontSize: 15.0,
          startPadding: 23.0,
          height: 45.0,
          enabled: false,
          questionText: questions[index],
          answerController: controllersList[index],
        );
      },
    );
  }
}
