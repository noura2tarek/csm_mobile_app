import 'package:csm_app/controllers/create_incident_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../widgets/create_ticket/cancel_button.dart';
import '../../../../widgets/create_ticket/submit_button.dart';
import '../../../../widgets/my_divider.dart';
import '../../../../widgets/quick_ticket/add_attachment_button.dart';
import '../../../../widgets/quick_ticket/custom_op_column.dart';
import '../../../../widgets/quick_ticket/file_row.dart';

class CreateIncidentScreen extends StatelessWidget {
  CreateIncidentScreen({super.key});

  final List<String> urgencyOptions = [
    AppStringsEn.low,
    AppStringsEn.medium,
    AppStringsEn.high
  ];

  @override
  Widget build(BuildContext context) {
    CreateIncidentControllerImp controller = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '65'.tr,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomOpColumn(
              descriptionController: controller.descriptionController,
              // Description star visibility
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
              child: GetBuilder<CreateIncidentControllerImp>(
                builder: (controller) => AddAttachmentButton(
                  attachEnabled: controller.attachEnabled,
                  onTab: () {
                    controller.addAttachment();
                  },
                ),
              ),
            ),
            const MyDivider(
              horizontalPadding: 0.0,
            ),
            /*--------- List of attachment files --------*/
            GetX<CreateIncidentControllerImp>(
              builder: (controller) {
                final List<PlatformFile> pickedFiles = controller.pickedFiles;
                final List<String> filesSizes = controller.filesSizes;
                return ListView.builder(
                  itemCount: pickedFiles.length,
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FileRow(
                      onPressed: () {
                        controller.removeFileAttachment(index: index);
                      },
                      icon: Icons.cancel_outlined,
                      fileName: pickedFiles[index].name,
                      fileSize: filesSizes[index],
                      fileImage: (pickedFiles[index].extension == 'jpg' ||
                              pickedFiles[index].extension == 'png' ||
                              pickedFiles[index].extension == 'svg')
                          ? Assets.imagesPhotoIcon
                          : Assets.imagesFileIcon,
                      //   controller.pickedFiles[index].type.split('/').first ==
                      //                                 'image'
                      //                             ? Assets.imagesPhotoIcon
                      //                             : Assets.imagesFileIcon,
                    );
                  },
                );
              },
            ),
            GetX<CreateIncidentControllerImp>(
              builder: (controller) {
                return Visibility(
                  visible: controller.pickedFiles.isEmpty,
                  child: const SizedBox(
                    height: 20.0,
                  ),
                );
              },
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
      ),
    );
  }
}
