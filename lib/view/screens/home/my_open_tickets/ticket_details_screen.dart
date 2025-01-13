import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/core/functions/functions.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../controllers/open_tickets/ticket_details_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../../../data/models/notes_model.dart';
import '../../../../data/models/ticket_details_model.dart';
import '../../../widgets/container_divider.dart';
import '../../../widgets/default_dialog.dart';
import '../../../widgets/my_divider.dart';
import '../../../widgets/ticket_details_widgets/add_note_button.dart';
import '../../../widgets/ticket_details_widgets/cancel_tickt_button.dart';
import '../../../widgets/ticket_details_widgets/details_info_row.dart';
import '../../../widgets/ticket_details_widgets/escalate_button.dart';
import '../../../widgets/ticket_details_widgets/note_item_widget.dart';
import '../../../widgets/ticket_details_widgets/reopen_button.dart';

class TicketDetailsScreen extends StatelessWidget {
  const TicketDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*---------- App Bar -----------*/
      appBar: CustomAppBar(
        title: '144'.tr,
      ),
      /*----------- Body ------------*/
      body: GetBuilder<TicketDetailsControllerImp>(
        builder: (controller) {
          TicketDetailsData? ticketModel;
          if (controller.ticketDetailsData != null) {
            ticketModel = controller.ticketDetailsData;
          } else {
            ticketModel = dummyTicketDetails;
          }
          String description = ticketModel?.description ?? "";
          String summary = ticketModel?.summary ?? "";
          List<NoteData> ticketNotes = controller.ticketNotes;
          String ticketType = controller.ticketType;
          String userImage = '';
          userImage = controller.customerInfoModel?.data!.image ?? '';
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ListView(
              children: [
                Skeletonizer(
                  enabled: controller.isLoading,
                  child: Column(
                    children: [
                      /*----------- Ticket Details column ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.all(23.0),
                        child: SizedBox(
                          height: Get.height * 0.12,
                          child: TicketColumn(
                            ticketType: ticketModel?.ticketType,
                            digitalItemName: ticketModel?.digitalItemName,
                            isOpenedVisible: true,
                            beforeDate: '17'.tr,
                            guiId: ticketModel?.guiId,
                            description: description,
                            summary: summary,
                            status: ticketModel?.status,
                            openedDate: ticketModel?.openedDate,
                          ),
                        ),
                      ),
                      const MyDivider(),
                      /*----------- First Row details ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.all(23.0),
                        child: DetailsInfoRow(
                          text1: '44'.tr,
                          text2: '45'.tr,
                          text3: '46'.tr,
                          text4: '47'.tr,
                          text5: ticketModel?.statusReason ?? "NA",
                          text6: ticketModel?.ticketType ?? "NA",
                          text7: ticketModel?.priority ?? "NA",
                          text8: ticketModel?.expectedResolution ?? "NA",
                        ),
                      ),
                      const MyDivider(),
                      /*----------- Second Row (Assignee) details ----------*/
                      Padding(
                        padding: const EdgeInsetsDirectional.all(23.0),
                        child: DetailsInfoRow(
                          text1: '50'.tr,
                          text2: '51'.tr,
                          text3: '52'.tr,
                          text4: '53'.tr,
                          text5: ticketModel?.assignedGroup ?? "NA",
                          text6: ticketModel?.assignee ?? "NA",
                          text7: ticketModel?.assigneeMobileNumber ?? "NA",
                          text8: ticketModel?.assigneeEmail ?? "NA",
                        ),
                      ),
                    ],
                  ),
                ),
                const ContainerDivider(),
                /*--------------- Escalate & reopen & cancel buttons -------------*/
                Padding(
                  padding: const EdgeInsetsDirectional.all(13.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    spacing: 10.0,
                    children: [
                      /*------------ Reopen button ----------*/
                      Expanded(
                        child: ConditionalBuilder(
                          condition: ticketModel?.status == "resolved",
                          builder: (context) => ReopenButton(
                            onPressed: () {
                              // show alert dialog
                              buildDefaultDialog(
                                ticketType: ticketType,
                                context: context,
                                titleForIncident: '113'.tr,
                                titleForRequest: '114'.tr,
                                bodyText: '115'.tr,
                                sureForIncident: '116'.tr,
                                sureForRequest: '117'.tr,
                                buttonColor: AppColors.primaryColor,
                                buttonText: '100'.tr,
                                // re open method
                                confirmPressed: () =>
                                    controller.reopenTicket(context: context),
                              );
                            },
                          ),
                          fallback: (context) => Container(
                            alignment: AlignmentDirectional.center,
                            height: 41.0,
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: Text(
                              '100'.tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      /*------------ Escalate button ----------*/
                      Expanded(
                        child: EscalateButton(
                          onPressed: () {
                            // show alert dialog contain check & buttons
                            buildDefaultDialog(
                              ticketType: ticketType,
                              context: context,
                              titleForIncident: '118'.tr,
                              titleForRequest: '119'.tr,
                              bodyText: '120'.tr,
                              sureForIncident: '121'.tr,
                              sureForRequest: '122'.tr,
                              buttonColor: AppColors.redColor,
                              buttonText: '99'.tr,
                              // escalate method
                              confirmPressed: () =>
                                  controller.escalateTicket(context: context),
                            );
                          },
                        ),
                      ),
                      /*------------ Cancel button ----------*/
                      Expanded(
                        child: CancelTicketButton(
                          onPressed: () {
                            buildDefaultDialog(
                              ticketType: ticketType,
                              context: context,
                              titleForIncident: '107'.tr,
                              titleForRequest: '108'.tr,
                              bodyText: '109'.tr,
                              sureForIncident: '110'.tr,
                              sureForRequest: '111'.tr,
                              buttonColor: AppColors.primaryColor,
                              buttonText: '112'.tr,
                              // cancel method
                              confirmPressed: () =>
                                  controller.cancelTicket(context: context),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const ContainerDivider(),
                /*-------------- Add note Button -------------*/
                AddNoteButton(
                  userImage: userImage,
                  controller: controller,
                ),
                if (controller.notesLoading) const LinearProgressIndicator(),
                const ContainerDivider(),
                /*-------------- List of notes -------------*/
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 23.0),
                  child: NotesListView(
                    ticketNotes: ticketNotes,
                    ticketType: ticketType,
                    ticketModel: ticketModel,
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

/////////////////////////////////////////////////
/*-------------- List of notes Widget -------------*/
class NotesListView extends StatelessWidget {
  const NotesListView({
    super.key,
    required this.ticketNotes,
    required this.ticketType,
    required this.ticketModel,
  });

  final List<NoteData> ticketNotes;
  final String ticketType;
  final TicketDetailsData? ticketModel;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: ticketNotes.length,
      itemBuilder: (context, index) {
        String noteTxt = ticketNotes[index].noteTxt ?? '';
        String authorName = ticketNotes[index].authorName ?? '';
        String authorImage = ticketNotes[index].authorImage ?? '';
        List<String> noteAttachments = ticketNotes[index].noteAttachment ?? [];
        return Visibility(
          visible: (noteTxt.isNotEmpty || noteAttachments.isNotEmpty),
          child: NoteItemWidget(
            authorImage: authorImage,
            authorName: authorName,
            noteDate: formatDate(ticketNotes[index].createdAt ?? ''),
            noteTxt: noteTxt,
            noteAttachments: noteAttachments,
            ticketType: ticketType,
            ticketModel: ticketModel,
          ),
        );
      },
      separatorBuilder: (context, index) {
        return const MyDivider(
          horizontalPadding: 0.0,
        );
      },
    );
  }
}
