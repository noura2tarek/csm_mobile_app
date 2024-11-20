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
  const CustomBodyList({
    super.key,
    this.isKnowledge = true,
    required this.firstTitle,
    required this.firstValue,
    required this.secondTitle,
    required this.secondValue,
    required this.attachments,
    this.thirdTitle,
    this.thirdValue,
    this.guiId,
    this.type,
    this.fourthTitle,
    this.fourthValue,
    this.fifthTitle,
    this.fifthValue,
    required this.url,
    this.isOutage = false,
  });

  final bool isKnowledge;
  final String firstTitle;
  final String firstValue;
  final String secondTitle;
  final String secondValue;
  final String? thirdTitle;
  final String? thirdValue;
  final String? type;
  final String? guiId;
  final String? fourthTitle;
  final String? fourthValue;
  final String? fifthTitle;
  final String? fifthValue;
  final List<AttachmentData>? attachments;
  final String url;
  final bool isOutage;

  @override
  Widget build(BuildContext context) {
    return ListView(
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
                const Text(' - '),
                KnDetailsHeadline(
                  text: type ?? "",
                ),
              ],
            ),
          ),
        ),
        Visibility(
          visible: isKnowledge,
          child: SizedBox(
            height: 8.0,
            child: Container(
              color: AppColors.lightWhite,
            ),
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
        Visibility(
          visible: isKnowledge,
          child: KnInfoText(text: fifthValue ?? ""),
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
                url: url,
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
