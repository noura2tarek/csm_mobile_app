import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:flutter/material.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../my_divider.dart';
import '../reactive_file_row.dart';
import '../ticket_details/custom_text.dart';
import '../ticket_details/info_custom_text.dart';

class KnDetailsBody extends StatelessWidget {
  KnDetailsBody({super.key, required this.knowledgeData});

  final KnowledgeData? knowledgeData;
  List<Attachment>? attachments;
  String type = '';
  String firstTitle = '';
  String firstValue = '';
  String secondTitle = '';
  String secondValue = '';
  String thirdTitle = '';
  String thirdValue = '';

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
        firstTitle = 'Question';
        secondTitle = 'Answer';
        thirdTitle = 'Technical Issues';
        firstValue = knowledgeData?.question ?? '';
        secondValue = knowledgeData?.answer ?? '';
        thirdValue = knowledgeData?.technicalIssues ?? '';
        break;
      case 'Problem & Resolution':
        firstTitle = 'Problem';
        secondTitle = 'Resolution';
        thirdTitle = 'Cause';
        firstValue = knowledgeData?.problem ?? '';
        secondValue = knowledgeData?.resolution ?? '';
        thirdValue = knowledgeData?.cause ?? '';
        break;
      case 'Known Error':
        firstTitle = 'Error';
        secondTitle = 'Root Cause';
        thirdTitle = 'Technical Notes';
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
              Text(
                '${knowledgeData?.guiId}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.0,
                    ),
              ),
              const Text(' - '),
              Text(
                mapping(knowledgeData?.knowledgeType ?? ""),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.0,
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
        /*----------- Knowledge details ----------*/
        CustomText(
          text: firstTitle,
          fontSize: 17.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: InfoCustomText(
            text: '$firstValue.',
          ),
        ),
        const MyDivider(),
        CustomText(
          text: secondTitle,
          fontSize: 17.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: InfoCustomText(
            text: '$secondValue.',
          ),
        ),
        const MyDivider(),
        CustomText(
          text: thirdTitle,
          fontSize: 17.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: InfoCustomText(
            text: '$thirdValue.',
          ),
        ),
        const MyDivider(),
        Visibility(
          visible: type == 'Known Error',
          child: const CustomText(
            text: 'Work Around Fix',
            fontSize: 17.0,
          ),
        ),
        Visibility(
          visible: type == 'Known Error',
          child: Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 15.0),
            child: InfoCustomText(
              text: '${knowledgeData?.workAroundFix}.',
            ),
          ),
        ),
        Visibility(visible: type == 'Known Error', child: const MyDivider()),
        const CustomText(
          text: 'Keywords',
          fontSize: 17.0,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 15.0),
          child: InfoCustomText(
            text: '${knowledgeData?.rootCause}.',
          ),
        ),
        SizedBox(
          height: 8.0,
          child: Container(
            color: AppColors.lightWhite,
          ),
        ),
        const CustomText(
          text: 'Attachments',
          fontSize: 16.0,
        ),
        SizedBox(
          height: 8.0,
          child: Container(
            color: AppColors.lightWhite,
          ),
        ),
        const SizedBox(height: 15),
        /*-------------- List of attachments -------------*/
        ...List.generate(
          attachments?.length ?? 0,
          (index) {
            String attachment = 'f';
            if (attachments?[index].attachment != null) {
              attachment = attachments?[index].attachment ?? " ";
            }
            return Padding(
              padding: const EdgeInsetsDirectional.only(
                bottom: 15.0,
                start: 23.0,
                end: 23.0,
              ),
              child: ReactiveFileRow(
                fileName: attachment,
                fileImage: attachment.split('.').last == 'png' ||
                        attachment.split('.').last == 'jpg' ||
                        attachment.split('.').last == 'svg' ||
                        attachment.split('.').last == 'ico'
                    ? Assets.imagesPhotoIcon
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
