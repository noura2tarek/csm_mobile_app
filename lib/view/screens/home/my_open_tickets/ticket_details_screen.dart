import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/core/functions/functions.dart';
import 'package:csm_app/view/widgets/create_ticket/ticket_column.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:csm_app/view/widgets/ticket_details/cancel_tickt_button.dart';
import 'package:csm_app/view/widgets/ticket_details/escalate_button.dart';
import 'package:csm_app/view/widgets/ticket_details/reopen_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/open_tickets/ticket_details_controller.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../data/models/notes_model.dart';
import '../../../../data/models/ticket_details_model.dart';
import '../../../widgets/default_dialog.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/quick_ticket/file_row.dart';
import '../../../widgets/ticket_details/details_custom_row.dart';

class TicketDetailsScreen extends StatelessWidget {
  const TicketDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TicketDetailsControllerImp>(
      builder: (controller) {
        TicketDetailsData? ticketModel = controller.ticketDetailsData;
        List<NoteData> ticketNotes = controller.ticketNotes;
        String ticketType = controller.ticketType;
        String? userImage;
        if (controller.customerInfoModel?.data!.image != null) {
          userImage = controller.customerInfoModel?.data!.image;
        }

        return Scaffold(
          /*----------- App Bar ------------*/
          appBar: CustomAppBar(
            title: capitalize(ticketModel?.description ??
                '${ticketModel?.digitalItemName ?? "loading"} ${ticketModel?.ticketType ?? ""}'),
          ),
          body: RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ListView(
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
                      widthStatusContainer: 84.0,
                      guiId: ticketModel?.guiId,
                      description: ticketModel?.description,
                      status: ticketModel?.status,
                      openedDate: ticketModel?.openedDate,
                    ),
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
                    text5: ticketModel?.statusReason ?? "Status reason..",
                    text6: ticketModel?.ticketType ?? "type",
                    text7: ticketModel?.priority ?? "priority..",
                    text8: ticketModel?.expectedResolution ??
                        "Expected resolution..",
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
                    text5: ticketModel?.assignedGroup ?? "assignee group..",
                    text6: ticketModel?.assignee ?? "Assignee name..",
                    text7: ticketModel?.assigneeMobileNumber ?? 'phone..',
                    text8: ticketModel?.assigneeEmail ?? "email..",
                  ),
                ),
                SizedBox(
                  height: 8.0,
                  child: Container(
                    color: AppColors.lightWhite,
                  ),
                ),
                /*--------------- Escalate & reopen & cancel buttons -------------*/
                Padding(
                  padding: const EdgeInsetsDirectional.all(13.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      /*------------ Reopen button ----------*/
                      Expanded(
                        child: ReopenButton(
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
                              buttonColor:
                                  AppColors.primaryColor.withOpacity(0.8),
                              buttonText: '100'.tr,
                              // re open method
                              onPressed: () => controller.reopenTicket(),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10.0),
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
                              buttonColor: AppColors.redColor.withOpacity(0.8),
                              buttonText: '99'.tr,
                              onPressed: () => controller.escalateTicket(),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10.0),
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
                              buttonColor:
                                  AppColors.primaryColor.withOpacity(0.8),
                              buttonText: '112'.tr,
                              // re open method
                              onPressed: () => controller.cancelTicket(),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 8.0,
                  child: Container(
                    color: AppColors.lightWhite,
                  ),
                ),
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
                                    placeholder: (context, url) => Container(
                                      height: 45.75,
                                      width: 45.75,
                                      color: AppColors.grey,
                                    ),
                                    imageUrl: userImage,
                                    progressIndicatorBuilder: (context, url,
                                            downloadProgress) =>
                                        CircularProgressIndicator(
                                            value: downloadProgress.progress),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  )
                                : Image.asset(Assets.imagesProfileIcon),
                          ),
                          const SizedBox(
                            width: 15.0,
                          ),
                          Text(
                            '69'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontSize: 16.0, color: AppColors.grey3),
                          ),
                          const Spacer(),
                          Image.asset(Assets.imagesAttachment),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 8.0,
                  child: Container(
                    color: AppColors.lightWhite,
                  ),
                ),
                /*-------------- List of notes -------------*/
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 23.0),
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: ticketNotes.length,
                    itemBuilder: (context, index) => Padding(
                      padding:
                          const EdgeInsetsDirectional.symmetric(vertical: 15.0),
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(45.0)),
                                ),
                                child: (ticketNotes[index].authorImage !=
                                            null &&
                                        ticketNotes[index]
                                            .authorImage!
                                            .isNotEmpty)
                                    ? CachedNetworkImage(
                                        width: 45.75,
                                        height: 45.75,
                                        placeholder: (context, url) =>
                                            Container(
                                          height: 45.75,
                                          width: 45.75,
                                          color: AppColors.grey,
                                        ),
                                        imageUrl: ticketNotes[index].authorImage ?? "",
                                        progressIndicatorBuilder: (context, url,
                                                downloadProgress) =>
                                            CircularProgressIndicator(
                                                value:
                                                    downloadProgress.progress),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      )
                                    : Image.asset(Assets.imagesProfileIcon),
                              ),
                              const SizedBox(
                                width: 15.0,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // user name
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
                                  // note date
                                  Text(
                                      ticketNotes[index]
                                              .createdAt
                                              ?.substring(0, 15) ??
                                          " date..",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .copyWith(
                                            color: AppColors.grey2,
                                            fontSize: 10.0,
                                          )),
                                ],
                              ),
                              const Spacer(),
                              IconButton(
                                  onPressed: () {
                                    // nav to edit note
                                  },
                                  icon: const Icon(
                                    Icons.more_vert_outlined,
                                    color: AppColors.lightGrey,
                                  )),
                            ],
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          const MyDivider(
                            horizontalPadding: 0.0,
                            color: AppColors.grey4,
                          ),
                          if (ticketNotes[index].noteTxt != null)
                            ConditionalBuilder(
                              condition: ticketNotes[index].noteTxt!.isNotEmpty,
                              builder: (context) => const SizedBox(
                                height: 15.0,
                              ),
                              fallback: (context) => const SizedBox(
                                height: 5.0,
                              ),
                            ),
                          if (ticketNotes[index].noteTxt != null)
                            Visibility(
                              visible: ticketNotes[index].noteTxt!.isNotEmpty,
                              child: Text(
                                ticketNotes[index].noteTxt ?? "Note Text",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 14),
                              ),
                            ),
                          if (ticketNotes[index].noteTxt != null)
                            Visibility(
                              visible: ticketNotes[index].noteTxt!.isNotEmpty,
                              child: const SizedBox(
                                height: 15.0,
                              ),
                            ),
                          // note file
                          if (ticketNotes[index].noteAttachement != null &&
                              ticketNotes[index].noteAttachement!.isNotEmpty)
                            FileRow(
                              fileName: ticketNotes[index]
                                      .noteAttachement
                                      ?.substring(15) ??
                                  "File..",
                              fileImage: ticketNotes[index]
                                              .noteAttachement!
                                              .split('.')
                                              .last ==
                                          'png' ||
                                      ticketNotes[index]
                                              .noteAttachement!
                                              .split('.')
                                              .last ==
                                          'jpg' ||
                                      ticketNotes[index]
                                              .noteAttachement!
                                              .split('.')
                                              .last ==
                                          'svg'
                                  ? Assets.imagesPhotoIcon
                                  : Assets.imagesFileIcon,
                              isTrailing: false,
                              startPadding: 0.0,
                            ),
                        ],
                      ),
                    ),
                    separatorBuilder: (context, index) {
                      return const MyDivider(
                        horizontalPadding: 0.0,
                      );
                    },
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
