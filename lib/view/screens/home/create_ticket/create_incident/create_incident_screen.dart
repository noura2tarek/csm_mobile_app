import 'package:csm_app/controllers/create_incident_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../widgets/create_ticket/cancel_button.dart';
import '../../../../widgets/create_ticket/submit_button.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/quick_ticket/add_attachment_button.dart';
import '../../../../widgets/quick_ticket/custom_op_column.dart';
import '../../../../widgets/quick_ticket/file_row.dart';

class CreateIncidentScreen extends StatelessWidget {
  const CreateIncidentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: GetBuilder<CreateIncidentControllerImp>(
        builder: (controller) {
          // final TextEditingController descriptionController = controller.descriptionController;
          final List<String> urgencyOptions = [AppStringsEn.low, AppStringsEn.high];
          //final List<File> pickedFiles = controller.pickedFiles;
          //final List<String> filesSizes = controller.filesSizes;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomOpColumn(
                  descriptionController: controller.descriptionController,
                  starVisible: false,
                  urgencyValue: controller.urgencyValue,
                  urgencyOptions: urgencyOptions,
                  operationalVisibility: true,
                  categoryName: controller.sDigitalCategoryName,
                  subCategoryName: controller.sDigitalSubCategoryName,
                  issueName: controller.sDigitalItemName,
                  onChanged: (value) => controller.onChanged(value: value),
                ),
                /*----------- Add Attachment button ----------*/
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      start: 18.0, top: 5.0, bottom: 5.0),
                  child: AddAttachmentButton(
                    attachEnabled: controller.attachEnabled,
                    onTab: () {
                      controller.addAttachment();
                    },
                  ),
                ),
                const MyDivider(
                  horizontalPadding: 0.0,
                ),
                /*--------- List of attachment files --------*/
                ...List.generate(
                  controller.pickedFiles.length, //controller.pickedFiles.length
                  (index) => GetX<CreateIncidentControllerImp>(
                    builder: (controller) => FileRow(
                      onPressed: () {
                        controller.removeFileAttachment(index: index);
                      },
                      fileName: controller.pickedFiles[index].name,
                      fileSize: controller.filesSizes[index],
                      fileImage: (controller.pickedFiles[index].extension ==
                                  'jpg' ||
                              controller.pickedFiles[index].extension == 'png' ||
                              controller.pickedFiles[index].extension == 'svg')
                          ? Assets.imagesPhotoIcon
                          : Assets.imagesFileIcon,
                      //   controller.pickedFiles[index].type.split('/').first ==
                      //                                 'image'
                      //                             ? Assets.imagesPhotoIcon
                      //                             : Assets.imagesFileIcon,
                    ),
                  ),
                ),
                if (controller.pickedFiles.isEmpty)
                  const SizedBox(
                    height: 20.0,
                  ),
                /*------------ Submit button ----------*/
                SubmitButton(
                  onPressed: () {
                    controller.addIncident(
                      description: controller.descriptionController.text,
                    );
                  },
                ),
                /*--------- Cancel button --------*/
                const CancelButton(),
              ],
            ),
          );
        },
      ),
    );
  }
}
