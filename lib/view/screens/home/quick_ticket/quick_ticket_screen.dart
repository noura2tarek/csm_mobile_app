//import 'dart:io';
//import 'dart:html';
import 'package:csm_app/controllers/quick_ticket/quick_ticket_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../widgets/create_ticket/cancel_button.dart';
import '../../../widgets/create_ticket/submit_button.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/my_divider.dart';
import '../../../widgets/quick_ticket/add_attachment_button.dart';
import '../../../widgets/quick_ticket/custom_drop_down_button.dart';
import '../../../widgets/quick_ticket/custom_op_column.dart';
import '../../../widgets/quick_ticket/custom_rich_text.dart';
import '../../../widgets/quick_ticket/file_row.dart';

class QuickTicketScreen extends StatelessWidget {
  QuickTicketScreen({super.key});

  final List<String> ticketOptions = [
    AppStringsEn.request,
    AppStringsEn.incident
  ];
  final List<String> urgencyOptions = [
    AppStringsEn.low,
    AppStringsEn.medium,
    AppStringsEn.high,
  ];

  @override
  Widget build(BuildContext context) {
    QuickTicketControllerImp quickTicketController = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '32'.tr,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*-------- Rich text - Choose Ticket type  -------*/
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, top: 20.0, bottom: 10.0),
              child: CustomRichText(
                text: '33'.tr,
              ),
            ),
            /*-------- Drop down button - Choose Ticket type  -------*/
            CustomDropDownButton(
              value: quickTicketController.ticketTypeValue,
              options: ticketOptions,
              onChanged: (value) =>
                  quickTicketController.onChangedTicketType(value: value),
            ),
            const SizedBox(
              height: 20.0,
            ),
            const MyDivider(
              horizontalPadding: 0.0,
            ),
            /*-------- Options Column - with urgency drop down -------*/
            CustomOpColumn(
              urgencyValue: quickTicketController.urgencyValue,
              urgencyOptions: urgencyOptions,
              descriptionController:
                  quickTicketController.descriptionController,
              // Description star visibility
              starVisible: false,
              onChanged: (value) =>
                  quickTicketController.onChangedUrgency(value: value),
            ),
            /*----------- Add Attachment button ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, top: 5.0, bottom: 5.0),
              child: GetBuilder<QuickTicketControllerImp>(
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
            GetX<QuickTicketControllerImp>(
              builder: (controller) {
                final List<PlatformFile> pickedFiles = controller.pickedFiles;
                final List<String> filesSizes = controller.filesSizes;
                return ListView.builder(
                  itemCount: pickedFiles.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FileRow(
                      onPressed: () {
                        controller.removeFileAttachment(index: index);
                      },
                      icon: Icons.cancel_outlined,
                      fileName: pickedFiles[index].name,
                      fileSize: filesSizes[index],
                      // fileImage:
                      //     controller.pickedFiles[index].type.split('/').first ==
                      //             'image'
                      //         ? Assets.imagesPhotoIcon
                      //         : Assets.imagesFileIcon,
                      fileImage: (pickedFiles[index].extension == 'jpg' ||
                              pickedFiles[index].extension == 'png' ||
                              pickedFiles[index].extension == 'svg')
                          ? Assets.imagesPhotoIcon
                          : Assets.imagesFileIcon,
                    );
                  },
                );
              },
            ),
            GetX<QuickTicketControllerImp>(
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
                quickTicketController.submitQuickTicket(
                    description:
                        quickTicketController.descriptionController.text);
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
