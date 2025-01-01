import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/data_source/remote/api_constants.dart';
import '../../../data/models/ticket_details_model.dart';
import '../custom_network_image.dart';
import '../reactive_file_widget.dart';

class NoteItemWidget extends StatelessWidget {
  const NoteItemWidget({
    super.key,
    required this.authorImage,
    required this.noteTxt,
    required this.noteAttachments,
    required this.ticketType,
    required this.ticketModel,
    required this.authorName,
    required this.noteDate,
  });

  final String authorName;
  final String authorImage;
  final String noteDate;
  final String noteTxt;
  final List<String> noteAttachments;
  final String ticketType;
  final TicketDetailsData? ticketModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //-- Note's User Name and photo & date Row --//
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
                child: (authorImage.isNotEmpty)
                    ? CustomNetworkImage(
                        imageUrl: authorImage,
                        height: 45.75,
                        width: 45.75,
                      )
                    : Image.asset(Assets.imagesProfileIcon),
              ),
              const SizedBox(
                width: 15.0,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //-- note author name --//
                  Text(
                    authorName,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 16.0,
                          color: AppColors.black,
                        ),
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  //-- note date Row --//
                  Visibility(
                    visible: noteDate.isNotEmpty,
                    child: Row(
                      children: [
                        Text(
                          noteDate.substring(0, 15),
                          style:
                              Theme.of(context).textTheme.bodySmall!.copyWith(
                                    color: AppColors.grey2,
                                    fontSize: 10.0,
                                  ),
                        ),
                        Text(
                          ",",
                          style:
                              Theme.of(context).textTheme.bodySmall!.copyWith(
                                    color: AppColors.grey2,
                                    fontSize: 10.0,
                                  ),
                        ),
                        Text(
                          noteDate.substring(15, 21),
                          style:
                              Theme.of(context).textTheme.bodySmall!.copyWith(
                                    color: AppColors.grey2,
                                    fontSize: 10.0,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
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
          //---- Note Text ----//
          Visibility(
            visible: noteTxt.isNotEmpty,
            child: Text(
              noteTxt,
              style:
                  Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
            ),
          ),
          Visibility(
            visible: noteAttachments.isNotEmpty,
            child: const SizedBox(
              height: 15.0,
            ),
          ),
          //---- Note File or files List ----//
          if (noteAttachments.isNotEmpty)
            ...List.generate(noteAttachments.length, (attachmentIndex) {
              return ReactiveFileWidget(
                url: ticketType == "request"
                    ? ApiConstants.downloadRequestNotePath(
                        requestId: ticketModel?.id ?? "",
                        noteAttachment: noteAttachments[attachmentIndex],
                      )
                    : ApiConstants.downloadIncidentNotePath(
                        incidentId: ticketModel?.id ?? "",
                        noteAttachment: noteAttachments[attachmentIndex],
                      ),
                fileName: noteAttachments[attachmentIndex],
                fileImage: fileAttachmentImage(
                    extension:
                        noteAttachments[attachmentIndex].split('.').last),
                startPadding: 0.0,
              );
            }),
        ],
      ),
    );
  }
}
