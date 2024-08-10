//import 'dart:html';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/create_ticket/cancel_button.dart';
import '../../../widgets/create_ticket/submit_button.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/quick_ticket/add_attachment_button.dart';
import '../../../widgets/quick_ticket/custom_drop_down_button.dart';
import '../../../widgets/quick_ticket/custom_op_column.dart';
import '../../../widgets/quick_ticket/custom_rich_text.dart';

// make it with getx controller
class QuickTicketScreen extends StatefulWidget {
  const QuickTicketScreen({super.key});

  @override
  State<QuickTicketScreen> createState() => _QuickTicketScreenState();
}

class _QuickTicketScreenState extends State<QuickTicketScreen> {
  ///?
  String ticketTypeValue = '30'.tr;

  ///list of types ticketOptions
  List<String> ticketOptions = ['30'.tr, '31'.tr];
  final descriptionController = TextEditingController();
  String urgencyValue = '37'.tr;
  List<String> urgencyOptions = ['37'.tr, '38'.tr];

  //final List<File> pickedFiles = [];
  final List<String> filesSizes = [];

  @override
  Widget build(BuildContext context) {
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
              value: ticketTypeValue,
              options: ticketOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    ticketTypeValue = value;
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
            // options
            CustomOpColumn(
              urgencyValue: urgencyValue,
              urgencyOptions: urgencyOptions,
              descriptionController: descriptionController,
              starVisible: false,  // star before description
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    urgencyValue = value;
                  });
                }
              },
            ),
            /*----------- Add Attachment button ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, top: 5.0, bottom: 5.0),
              child: AddAttachmentButton(
                onTab: () async {
                  // await pickFile().then((file) async {
                  //   if (file != null) {
                  //     print(file.toString());
                  //     // MB =bytes / 1000000
                  //     String formattedSize =
                  //         getFileSizeString(bytes: file.size);
                  //     print(formattedSize);
                  //     //print(file.extension);
                  //     print(file.path);
                  //     setState(() {
                  //       pickedFiles.add(file);
                  //       filesSizes.add(formattedSize);
                  //     });
                  //   }
                  // });
                },
              ),
            ),
            const MyDivider(
              horizontalPadding: 0.0,
            ),
            /*--------- List of attachment files --------*/
            // ...List.generate(
            //   pickedFiles.length,
            //   (index) => FileRow(
            //     onPressed: () {
            //       removeFile(pickedFiles: pickedFiles, index: index);
            //       setState(() {});
            //     },
            //     fileName: pickedFiles[index].name,
            //     fileSize: filesSizes[index],
            //     fileImage: Assets.imagesPdf,
            //     // fileImage: pickedFiles[index].extension == 'jpg' ||
            //     //         pickedFiles[index].extension == 'png'
            //     //     ? Assets.imagesPhotoIcon
            //     //     : Assets.imagesPdf,
            //   ),
            // ),
            // if (pickedFiles.isEmpty)
            //   const SizedBox(
            //     height: 20.0,
            //   ),
            /*------------ Submit button ----------*/
            SubmitButton(
              onPressed: () {
                // submit quick ticket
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
