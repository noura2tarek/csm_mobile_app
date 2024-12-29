import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:csm_app/view/widgets/reactive_file_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_images.dart';
import '../../data/models/attachment_model.dart';
import 'container_divider.dart';
import 'knowledge_Base/kn_details_headline.dart';
import 'knowledge_Base/kn_info_text.dart';
import 'my_divider.dart';
import 'ticket_details_widgets/custom_text.dart';

class CustomBodyList extends StatelessWidget {
  CustomBodyList({
    super.key,
    this.knowledgeData,
    this.firstTitle,
    this.firstValue = '',
    this.secondTitle,
    this.secondValue = '',
    this.thirdTitle,
    this.thirdValue = '',
    this.type,
    this.fourthValue = '',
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
  String firstValue;
  String? secondTitle;
  String secondValue;
  String? thirdTitle;
  String thirdValue;
  final String? type;
  final String? guiId;
  final String? id;
  final String fourthValue;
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
        /*---------- knowledge GUI Id & type ---------*/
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
        /*--------- Outage or announcement GUI Id -------*/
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
        const ContainerDivider(),
        /*----------- Knowledge or announcement or outage details ----------*/
        Visibility(
          visible: firstValue.isNotEmpty,
          child: CustomText(
            text: firstTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        KnInfoText(text: firstValue),
        Visibility(
          visible: firstValue.isNotEmpty,
          child: const MyDivider(),
        ),
        Visibility(
          visible: secondValue.isNotEmpty,
          child: CustomText(
            text: secondTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        KnInfoText(text: secondValue),
        Visibility(
            visible: (isOutage || isKnowledge) && secondValue.isNotEmpty,
            child: const MyDivider()),
        Visibility(
          visible: (isOutage || isKnowledge) && thirdValue.isNotEmpty,
          child: CustomText(
            text: thirdTitle ?? "",
            fontSize: 17.0,
          ),
        ),
        Visibility(
          visible: isOutage || isKnowledge,
          child: KnInfoText(text: thirdValue),
        ),
        Visibility(
            visible: isKnowledge && thirdValue.isNotEmpty,
            child: const MyDivider()),
        // work around fix - fourth title
        Visibility(
          visible: type == 'Known Error' &&
              isKnowledge == true &&
              fourthValue.isNotEmpty,
          child: CustomText(
            text: '162'.tr,
            fontSize: 17.0,
          ),
        ),
        // Fourth value //
        Visibility(
          visible: type == 'Known Error' && isKnowledge == true,
          child: KnInfoText(text: fourthValue),
        ),
        Visibility(
            visible: type == 'Known Error' && fourthValue.isNotEmpty,
            child: const MyDivider()),
        // Keywords -- fifth title
        Visibility(
          visible: isKnowledge,
          child: CustomText(
            text: '163'.tr,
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
        //-- White container --//
        const ContainerDivider(),
        //-- Attachments text --//
        Visibility(
          visible: attachments?.isNotEmpty ?? false,
          child: CustomText(
            text: '164'.tr,
            fontSize: 16.0,
          ),
        ),
        //-- White container --//
        Visibility(
          visible: attachments?.isNotEmpty ?? false,
          child: const ContainerDivider(),
        ),
        Visibility(
          visible: attachments?.isNotEmpty ?? false,
          child: const SizedBox(height: 15),
        ),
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
