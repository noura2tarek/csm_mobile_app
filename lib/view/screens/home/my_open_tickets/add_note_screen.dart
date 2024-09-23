import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/note/add_note_controller.dart';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_appbar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/app_images.dart';
import '../../../widgets/quick_ticket/file_row.dart';

DateFormat dateFormat = DateFormat().add_yMd();

class AddNoteScreen extends StatelessWidget {
  const AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AddNoteControllerImp controller = Get.find();
    return Scaffold(
      appBar: CustomAppBar(
        title: '69'.tr,
        actions: [
          IconButton(
            onPressed: () {
              // call add note method
              controller.addNoteToTicket(
                  noteTxt: controller.noteController.text);
            },
            icon: const Icon(
              Icons.check_circle_outline,
              color: AppColors.orange,
              size: 30.0,
            ),
          ),
          /*---------------  Attach Icon Button  ----------------*/
          GetBuilder<AddNoteControllerImp>(
            builder: (controller) => ConditionalBuilder(
              condition: controller.attachEnabled,
              builder: (context) => IconButton(
                onPressed: () {
                  // pick file from phone
                  controller.pickFileAttachment();
                },
                icon: const Icon(
                  Icons.attach_file_outlined,
                  size: 27.0,
                ),
              ),
              fallback: (context) => const Padding(
                padding: EdgeInsetsDirectional.only(end: 10.0),
                child: Icon(
                  Icons.attach_file_outlined,
                  size: 27.0,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Text(
        dateFormat.format(DateTime.now()),
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(fontSize: 16.0, color: AppColors.grey2),
        textAlign: TextAlign.center,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /*----------------  Note TextField  ------------------*/
            TextField(
              maxLines: 1,
              keyboardType: TextInputType.text,
              controller: controller.noteController,
              decoration: InputDecoration(
                hintText: '96'.tr,
                hintStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: AppColors.lightGrey, fontSize: 16.0),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
            const Spacer(),
            /*--------- List of attachment files --------*/
            GetX<AddNoteControllerImp>(
              builder: (controller) {
                final List<PlatformFile> pickedFiles = controller.pickedFiles;
                final List<String> filesSizes = controller.filesSizes;
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: pickedFiles.length,
                  itemBuilder: (context, index) => FileRow(
                    icon: Icons.cancel_outlined,
                    onPressed: () {
                      controller.removeFileAttachment(index: index);
                    },
                    fileName: pickedFiles[index].name,
                    fileSize: filesSizes[index],
                    fileImage: (pickedFiles[index].extension == 'jpg' ||
                            pickedFiles[index].extension == 'png' ||
                            pickedFiles[index].extension == 'svg')
                        ? Assets.imagesPhotoIcon
                        : Assets.imagesFileIcon,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
