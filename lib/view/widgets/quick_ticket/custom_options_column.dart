// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/functions/functions.dart';
// import '../../../core/utils/app_colors.dart';
// import '../../../core/utils/app_images.dart';
// import '../../../core/utils/app_routes.dart';
// import '../../../core/utils/app_strings_en.dart';
// import '../create_ticket/cancel_button.dart';
// import '../create_ticket/submit_button.dart';
// import '../myDivider.dart';
// import 'add_attachment_button.dart';
// import 'custom_drop_down_button.dart';
// import 'custom_rich_text.dart';
// import 'file_row.dart';
//
// class CustomOptionsColumn extends StatelessWidget {
//   CustomOptionsColumn({
//     super.key,
//     required this.submitFunction,
//     this.operationalVisibility = false,
//     this.onChanged,
//     required this.urgencyValue,
//     required this.urgencyOptions,
//     required this.descriptionController,
//     required this.pickedFiles,
//     required this.filesSizes,
//     this.categoryName,
//     this.subCategoryName,
//     this.issueName,
//     required this.addAttachmentMethod,
//   });
//
//   final void Function()? submitFunction;
//   final bool operationalVisibility;
//   final void Function(String?)? onChanged;
//   final String urgencyValue;
//   final List<String> urgencyOptions;
//   final TextEditingController descriptionController;
//   final List<PlatformFile> pickedFiles;
//   final List<String> filesSizes;
//   final void Function()? addAttachmentMethod;
//   String? categoryName;
//   String? subCategoryName;
//   String? issueName;
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//          // CustomOpColumn(),
//           /*----------- Add Attachment button ----------*/
//           Padding(
//             padding: const EdgeInsetsDirectional.only(
//                 start: 18.0, top: 5.0, bottom: 5.0),
//             child: AddAttachmentButton(
//               onTab: addAttachmentMethod,
//             ),
//           ),
//           const MyDivider(
//             horizontalPadding: 0.0,
//           ),
//           /*--------- List of attachment files --------*/
//           ...List.generate(
//             pickedFiles.length,
//             (index) => FileRow(
//               onPressed: () {
//                 //removeFile(pickedFiles: pickedFiles, index: index);
//               },
//               fileName: pickedFiles[index].name,
//               fileSize: filesSizes[index],
//               fileImage: pickedFiles[index].extension == 'jpg' ||
//                       pickedFiles[index].extension == 'png'
//                   ? Assets.imagesPhotoIcon
//                   : Assets.imagesPdf,
//             ),
//           ),
//           if (pickedFiles.isEmpty)
//             const SizedBox(
//               height: 20.0,
//             ),
//           /*------------ Submit button ----------*/
//           SubmitButton(
//             onPressed: submitFunction,
//           ),
//           /*--------- Cancel button --------*/
//           const CancelButton(),
//         ],
//       ),
//     );
//   }
// }
