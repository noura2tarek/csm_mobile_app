import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/functions/functions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/utils/app_routes.dart';
import '../../../core/utils/app_strings_en.dart';
import '../create_ticket/cancel_button.dart';
import '../create_ticket/submit_button.dart';
import '../myDivider.dart';
import 'add_attachment_button.dart';
import 'custom_drop_down_button.dart';
import 'custom_rich_text.dart';
import 'file_row.dart';

class CustomOptionsColumn extends StatefulWidget {
  const CustomOptionsColumn({
    super.key,
    required this.submitFunction,
    this.operationalVisibility = false,
  });

  final void Function()? submitFunction;
  final bool operationalVisibility;

  @override
  State<CustomOptionsColumn> createState() => _CustomOptionsColumnState();
}

class _CustomOptionsColumnState extends State<CustomOptionsColumn> {
  ///?
  String urgencyValue = '37'.tr;
  final List<String> urgencyOptions = ['37'.tr, '38'.tr];
  final descriptionController = TextEditingController();
  final List<PlatformFile> pickedFiles = [];
  final List<String> filesSizes = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*-------- Rich text - Description  -------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
            child: CustomRichText(text: '34'.tr),
          ),
          const SizedBox(
            height: 10.0,
          ),
          /*-------- Description Text field widget -------*/
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 18.0),
            child: TextField(
              controller: descriptionController,
              cursorHeight: 25.0,
              maxLines: 2,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: AppColors.grey.withOpacity(0.7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: AppColors.grey.withOpacity(0.7)),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20.0,
          ),
          const MyDivider(
            horizontalPadding: 0.0,
          ),
          const SizedBox(
            height: 20.0,
          ),
          /*-------- Urgency Rich text -------*/
          Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 18.0, bottom: 10.0),
            child: CustomRichText(
              text: '35'.tr,
            ),
          ),
          /*--------- Urgency Drop down button --------*/
          CustomDropDownButton(
            value: urgencyValue,
            options: urgencyOptions,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  urgencyValue = value;
                });
              }
            },
          ),
          const SizedBox(
            height: 20.0,
          ),
          const MyDivider(
            horizontalPadding: 0.0,
          ),
          /*-------- Digital categories text -------*/

          Visibility(
            visible: widget.operationalVisibility,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
              child: Text(
                '63'.tr,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 16.0),
              ),
            ),
          ),

          /*-------- Items of Digital categories -------*/
          Visibility(
            visible: widget.operationalVisibility,
            child: GestureDetector(
              onTap: () {
                // nav to select category screen
                Get.toNamed(AppRoutes.selectCategoryRoute);
              },
              child: Container(
                margin: const EdgeInsetsDirectional.all(20.0),
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 8.0, vertical: 10.0),
                height: 43.0,
                width: MediaQuery.of(context).size.width / 1.1,
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.grey),
                    borderRadius: BorderRadius.circular(4.0)),
                child: Row(
                  children: [
                    // These Operational categories from database
                    Text(
                      AppStringsEn.financeService,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const Padding(
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 3.0),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.grey3,
                        size: 10.0,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        AppStringsEn.networkAndSecurity,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 3.0),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.grey3,
                        size: 10.0,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        AppStringsEn.networkDown,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.grey2,
                      size: 20.0,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: widget.operationalVisibility,
            child: const MyDivider(
              horizontalPadding: 0.0,
            ),
          ),

          /*----------- Add Attachment button ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(
                start: 18.0, top: 5.0, bottom: 5.0),
            child: AddAttachmentButton(
              onTab: () async {
                // pick file from phone
                pickFile().then((file) {
                  if (file != null) {
                    print(file.name);
                    // MB =bytes / 1000000
                    String formattedSize = getFileSizeString(bytes: file.size);
                    print(formattedSize);
                    print(file.extension);
                    print(file.path);
                    setState(() {
                      pickedFiles.add(file);
                      filesSizes.add(formattedSize);
                    });
                  }
                });
              },
            ),
          ),
          const MyDivider(
            horizontalPadding: 0.0,
          ),
          /*--------- List of attachment files --------*/
          ...List.generate(
            pickedFiles.length,
            (index) => Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, top: 10.0, bottom: 20.0),
              child: FileRow(
                fileName: pickedFiles[index].name,
                fileSize: filesSizes[index],
                fileImage: pickedFiles[index].extension == 'jpg' || pickedFiles[index].extension ==  'png'?  Assets.imagesPhotoIcon : Assets.imagesPdf,
              ),
            ),
          ),
          if (pickedFiles.isEmpty)
            const SizedBox(
              height: 20.0,
            ),
          /*------------ Submit button ----------*/
          SubmitButton(
            onPressed: widget.submitFunction,
          ),
          /*--------- Cancel button --------*/
          const CancelButton(),
        ],
      ),
    );
  }
}
