import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:csm_app/view/widgets/ticket_details/cancel_tickt_button.dart';
import 'package:csm_app/view/widgets/ticket_details/details_info_row.dart';
import 'package:csm_app/view/widgets/ticket_details/escalate_button.dart';
import 'package:csm_app/view/widgets/ticket_details/reopen_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../controllers/open_tickets/ticket_details_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../data/data_source/remote/api_constants.dart';
import '../../../../data/data_source/static/lists/lists.dart';
import '../../../../data/models/notes_model.dart';
import '../../../../data/models/ticket_details_model.dart';
import '../../../widgets/container_divider.dart';
import '../../../widgets/default_dialog.dart';
import '../../../widgets/my_divider.dart';
import '../../../widgets/reactive_file_widget.dart';
import '../../../widgets/ticket_details/custom_text.dart';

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
          String? userImage;
          if (controller.customerInfoModel?.data!.image != null) {
            userImage = controller.customerInfoModel?.data!.image;
          }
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
                                buttonColor: AppColors.primaryColor.withValues(
                                  alpha: 0.8,
                                  red: 1.0,
                                  green: 1.0,
                                  blue: 1.0,
                                ),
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
                              buttonColor: AppColors.redColor.withValues(
                                alpha: 0.8,
                                red: 1.0,
                                green: 1.0,
                                blue: 1.0,
                              ),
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
                              buttonColor: AppColors.primaryColor.withValues(
                                alpha: 0.8,
                                red: 1.0,
                                green: 1.0,
                                blue: 1.0,
                              ),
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
                Padding(
                  padding: const EdgeInsetsDirectional.all(10.0),
                  child: InkWell(
                    onTap: () {
                      controller.goToAddNote();
                    },
                    child: Padding(
                      padding: const EdgeInsetsDirectional.all(10.0),
                      child: Row(
                        children: [
                          //--  User Photo  --//
                          Container(
                            width: 45.75,
                            height: 45.75,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(45.0)),
                            ),
                            child: (userImage != null && userImage.isNotEmpty)
                                ? CachedNetworkImage(
                                    width: 45.75,
                                    height: 45.75,
                                    imageUrl: userImage,
                                    fit: BoxFit.cover,
                                    progressIndicatorBuilder:
                                        (context, url, downloadProgress) =>
                                            CircularProgressIndicator(
                                      value: downloadProgress.progress,
                                    ),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  )
                                : Image.asset(Assets.imagesProfileIcon),
                          ),
                          const SizedBox(
                            width: 15.0,
                          ),
                          // Add note text //
                          CustomText(
                            text: '69'.tr,
                            fontSize: 16.0,
                            startPadding: 0.0,
                            bottomPadding: 0.0,
                            topPadding: 0.0,
                          ),
                          const Spacer(),
                          Image.asset(Assets.imagesAttachment),
                        ],
                      ),
                    ),
                  ),
                ),
                if (controller.notesLoading) const LinearProgressIndicator(),
                const ContainerDivider(),
                /*-------------- List of notes -------------*/
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 23.0),
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: ticketNotes.length,
                    itemBuilder: (context, index) {
                      String noteTxt = ticketNotes[index].noteTxt ?? "";
                      List<String> noteAttachments =
                          ticketNotes[index].noteAttachment ?? [];
                      return Visibility(
                        visible:
                            (noteTxt.isNotEmpty && noteAttachments.isNotEmpty),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                              vertical: 15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  //-- Note's User Photo  --//
                                  Container(
                                    width: 45.75,
                                    height: 45.75,
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(45.0),
                                      ),
                                    ),
                                    child: (ticketNotes[index].authorImage !=
                                                null &&
                                            ticketNotes[index]
                                                .authorImage!
                                                .isNotEmpty)
                                        ? CachedNetworkImage(
                                            width: 45.75,
                                            height: 45.75,
                                            fit: BoxFit.cover,
                                            imageUrl: ticketNotes[index]
                                                    .authorImage ??
                                                "",
                                            progressIndicatorBuilder: (context,
                                                    url, downloadProgress) =>
                                                CircularProgressIndicator(
                                                    value: downloadProgress
                                                        .progress),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(Icons.error),
                                          )
                                        : Image.asset(Assets.imagesProfileIcon),
                                  ),
                                  const SizedBox(
                                    width: 15.0,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      //-- user name --//
                                      Text(
                                        ticketNotes[index].authorName ??
                                            "User Name",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              fontSize: 16.0,
                                              color: AppColors.black,
                                            ),
                                      ),
                                      const SizedBox(
                                        height: 5.0,
                                      ),
                                      //-- note date --//
                                      Row(
                                        children: [
                                          Text(
                                            ticketNotes[index]
                                                    .createdAt
                                                    ?.substring(0, 15) ??
                                                " date.",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                  color: AppColors.grey2,
                                                  fontSize: 10.0,
                                                ),
                                          ),
                                          Text(
                                            ",",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                  color: AppColors.grey2,
                                                  fontSize: 10.0,
                                                ),
                                          ),
                                          Text(
                                            ticketNotes[index]
                                                    .createdAt
                                                    ?.substring(15, 21) ??
                                                " date.",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                  color: AppColors.grey2,
                                                  fontSize: 10.0,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 5.0,
                              ),
                              const MyDivider(
                                horizontalPadding: 0.0,
                                color: AppColors.grey4,
                              ),
                              ConditionalBuilder(
                                condition: noteTxt.isNotEmpty,
                                builder: (context) => const SizedBox(
                                  height: 15.0,
                                ),
                                fallback: (context) => const SizedBox(
                                  height: 5.0,
                                ),
                              ),

                              Visibility(
                                visible: noteTxt.isNotEmpty,
                                child: Text(
                                  noteTxt,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(fontSize: 14),
                                ),
                              ),

                              Visibility(
                                visible: noteTxt.isNotEmpty,
                                child: const SizedBox(
                                  height: 15.0,
                                ),
                              ),
                              //-- Note File or files --//
                              if (noteAttachments.isNotEmpty)
                                ...List.generate(noteAttachments.length,
                                    (attachmentIndex) {
                                  return ReactiveFileWidget(
                                    url: ticketType == "request"
                                        ? ApiConstants.downloadRequestNotePath(
                                            requestId: ticketModel?.id ?? "",
                                            noteAttachment: noteAttachments[
                                                attachmentIndex],
                                          )
                                        : ApiConstants.downloadIncidentNotePath(
                                            incidentId: ticketModel?.id ?? "",
                                            noteAttachment: noteAttachments[
                                                attachmentIndex],
                                          ),
                                    fileName: noteAttachments[attachmentIndex],
                                    fileImage: noteAttachments[attachmentIndex]
                                                    .split('.')
                                                    .last ==
                                                'png' ||
                                            noteAttachments[attachmentIndex]
                                                    .split('.')
                                                    .last ==
                                                'jpg' ||
                                            noteAttachments[attachmentIndex]
                                                    .split('.')
                                                    .last ==
                                                'svg'
                                        ? Assets.imagesPhotoIcon
                                        : Assets.imagesFileIcon,
                                    startPadding: 0.0,
                                  );
                                }),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const MyDivider(
                        horizontalPadding: 0.0,
                      );
                    },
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
