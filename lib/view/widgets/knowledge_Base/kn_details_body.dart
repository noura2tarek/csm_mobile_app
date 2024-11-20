import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../data/data_source/remote/api_constants.dart';
import '../my_divider.dart';
import '../reactive_file_widget.dart';
import '../ticket_details/custom_text.dart';
import 'kn_details_headline.dart';
import 'kn_info_text.dart';

class KnDetailsBody extends StatelessWidget {
  KnDetailsBody(
      {super.key, required this.knowledgeData, this.isKnowledge = true});

  final KnowledgeData? knowledgeData;
  List<Attachment>? attachments = [];
  String type = '';
  String firstTitle = '';
  String firstValue = '';
  String secondTitle = '';
  String secondValue = '';
  String thirdTitle = '';
  String thirdValue = '';
  final bool isKnowledge;

  @override
  Widget build(BuildContext context) {
    if (knowledgeData?.attachment != null) {
      attachments = knowledgeData?.attachment;
    }
    if (knowledgeData?.knowledgeType != null) {
      type = mapping(knowledgeData?.knowledgeType ?? "");
    }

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
    return ListView(
      children: [
        /*----------- knowledge id & type ----------*/
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 23.0, bottom: 13.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              KnDetailsHeadline(text: '${knowledgeData?.guiId}'),
              const Text(' - '),
              KnDetailsHeadline(
                text: mapping(knowledgeData?.knowledgeType ?? ""),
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
        /*----------- Knowledge details ----------*/
        CustomText(
          text: firstTitle,
          fontSize: 17.0,
        ),
        KnInfoText(text: firstValue),
        const MyDivider(),
        CustomText(
          text: secondTitle,
          fontSize: 17.0,
        ),
        KnInfoText(text: secondValue),
        const MyDivider(),
        CustomText(
          text: thirdTitle,
          fontSize: 17.0,
        ),
        KnInfoText(text: thirdValue),
        const MyDivider(),
        // work around fix
        Visibility(
          visible: type == 'Known Error',
          child: CustomText(
            text: '162'.tr,
            fontSize: 17.0,
          ),
        ),
        Visibility(
          visible: type == 'Known Error',
          child: KnInfoText(text: '${knowledgeData?.workAroundFix}'),
        ),
        Visibility(visible: type == 'Known Error', child: const MyDivider()),
        // keywords
        CustomText(
          text: '163'.tr,
          fontSize: 17.0,
        ),
        KnInfoText(text: '${knowledgeData?.keywords}'),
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
                // knowledge API download path
                url: ApiConstants.downloadKnowledgeAttachmentPath(
                  attachment: attachment,
                  knowledgeId: knowledgeData?.id ?? "",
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
