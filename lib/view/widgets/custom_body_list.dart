import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:csm_app/view/widgets/reactive_file_widget.dart';
import 'package:csm_app/view/widgets/ticket_details/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_images.dart';
import '../../data/models/attachment_model.dart';
import 'knowledge_Base/kn_details_headline.dart';
import 'knowledge_Base/kn_info_text.dart';
import 'my_divider.dart';

class CustomBodyList extends StatelessWidget {
  CustomBodyList({
    super.key,
    this.knowledgeData,
    this.firstTitle,
    this.firstValue,
    this.secondTitle,
    this.secondValue,
    this.thirdTitle,
    this.thirdValue,
    this.type,
    this.fourthTitle,
    this.fourthValue,
    this.fifthTitle,
    this.fifthValue,
    required this.attachments,
    required this.guiId,
    required this.id,
    this.isKnowledge = true,
    this.isOutage = false,
    this.isAnnouncement = false,
  });

  final bool isKnowledge;
  final KnowledgeData? knowledgeData;
  String? firstTitle;
  String? firstValue;
  String? secondTitle;
  String? secondValue;
  String? thirdTitle;
  String? thirdValue;
  final String? type;
  final String? guiId;
  final String? id;
  final String? fourthTitle;
  final String? fourthValue;
  final String? fifthTitle;
  final List<String>? fifthValue;
  final List<AttachmentData>? attachments;
  final bool isOutage;
  final bool isAnnouncement;

  @override
  Widget build(BuildContext context) {
    if (isKnowledge) {
      switch (type) {
        case 'How To':
          firstTitle = '153'.tr;
          secondTitle = '154'.tr;
          thirdTitle = '155'.tr;
          firstValue = knowledgeData?.question ?? '';
          secondValue = knowledgeData?.answer ?? '';
          thirdValue = knowledgeData?.technicalIssues ?? '';
          break;
        case 'Problem & Resolution':
          firstTitle = '156'.tr;
          secondTitle = '157'.tr;
          thirdTitle = '158'.tr;
          firstValue = knowledgeData?.problem ?? '';
          secondValue = knowledgeData?.resolution ?? '';
          thirdValue = knowledgeData?.cause ?? '';
          break;
        case 'Known Error':
          firstTitle = '159'.tr;
          secondTitle = '160'.tr;
          thirdTitle = '161'.tr;
          firstValue = knowledgeData?.error ?? '';
          secondValue = knowledgeData?.rootCause ?? '';
          thirdValue = knowledgeData?.technicalNotes ?? '';
          break;
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /*----------- knowledge id & type ----------*/
        Visibility(
          visible: isKnowledge,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(top: 23.0, bottom: 13.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                KnDetailsHeadline(text: guiId ?? ""),
                const Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 5.0),
                  child: Text('-'),
                ),
                KnDetailsHeadline(
                  text: type ?? "",
                ),
              ],
            ),
          ),
        ),
        Visibility(
          visible: isOutage || isAnnouncement,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
                top: 23.0, bottom: 13.0, start: 23.0),
            child: KnDetailsHeadline(
              text: guiId ?? "",
              textColor: AppColors.grey3,
              fontSize: 17.0,
            ),
          ),
        ),
        SizedBox(
          height: 8.0,
          child: Container(
            color: AppColors.lightWhite,
          ),
        ),
        /*----------- Knowledge details ----------*/
        CustomText(
          text: firstTitle ?? "",
          fontSize: 17.0,
        ),
        KnInfoText(text: firstValue ?? ""),
        const MyDivider(),
        CustomText(
          text: secondTitle ?? "",
          fontSize: 17.0,
        ),
        KnInfoText(text: secondValue ?? ""),
        Visibility(visible: isOutage || isKnowledge, child: const MyDivider()),
        Visibility(
          visible: isOutage || isKnowledge,
          child: CustomText(
            text: thirdTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        Visibility(
            visible: isOutage || isKnowledge,
            child: KnInfoText(text: thirdValue ?? "")),
        Visibility(visible: isKnowledge, child: const MyDivider()),
        //'162'.tr
        //work around fix
        Visibility(
          visible: type == 'Known Error' && isKnowledge == true,
          child: CustomText(
            text: fourthTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        Visibility(
          visible: type == 'Known Error' && isKnowledge == true,
          child: KnInfoText(text: fourthValue ?? ""),
        ),
        Visibility(visible: type == 'Known Error', child: const MyDivider()),
        //163'.tr
        // keywords
        Visibility(
          visible: isKnowledge,
          child: CustomText(
            text: fifthTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        // Keywords value
        Visibility(
          visible: isKnowledge,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: fifthValue?.length ?? 0,
            itemBuilder: (context, index) {
              return KnInfoText(text: fifthValue?[index] ?? "");
            },
          ),
        ),
        SizedBox(
          height: 8.0,
          child: Container(
            color: AppColors.lightWhite,
          ),
        ),
        // Attachments text //
        Visibility(
          visible: attachments?.isNotEmpty ?? false,
          child: CustomText(
            text: '164'.tr,
            fontSize: 16.0,
          ),
        ),
        // White container //
        Visibility(
          visible: attachments?.isNotEmpty ?? false,
          child: SizedBox(
            height: 8.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
          ),
        ),
        const SizedBox(height: 15),
        /*-------------- List of attachments -------------*/
        ...List.generate(
          attachments?.length ?? 0,
          (index) {
            String attachment = '';
            if (attachments?[index].attachment != null) {
              attachment = attachments?[index].attachment ?? " ";
            }
            return Padding(
              padding: const EdgeInsetsDirectional.only(
                bottom: 15.0,
                start: 23.0,
                end: 23.0,
              ),
              child: ReactiveFileWidget(
                //  API download path
                url: isOutage
                    ? ApiConstants.downloadOutageAttachmentPath(
                        outGuiId: guiId ?? "",
                        attachment: attachment,
                      )
                    : isAnnouncement
                        ? ApiConstants.downloadAnnouncementAttachmentPath(
                            annGuiId: guiId ?? "", attachment: attachment)
                        : ApiConstants.downloadKnowledgeAttachmentPath(
                            attachment: attachment,
                            knowledgeId: id ?? "",
                          ),
                fileName: attachment,
                fileImage: (attachment.isNotEmpty)
                    ? attachment.split('.').last == 'png' ||
                            attachment.split('.').last == 'jpg' ||
                            attachment.split('.').last == 'svg' ||
                            attachment.split('.').last == 'ico'
                        ? Assets.imagesPhotoIcon
                        : Assets.imagesFileIcon
                    : Assets.imagesFileIcon,
                startPadding: 0.0,
              ),
            );
          },
        ),
      ],
    );
  }
}
