import 'package:csm_app/view/widgets/custom_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/functions/functions.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../widgets/custom_appBar.dart';
import '../../../widgets/myDivider.dart';
import '../../../widgets/quick_ticket/add_attachment_button.dart';
import '../../../widgets/quick_ticket/custom_drop_down_button.dart';
import '../../../widgets/quick_ticket/custom_rich_text.dart';
import '../../../widgets/quick_ticket/file_row.dart';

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

  ///?
  String urgencyValue = '37'.tr;
  List<String> urgencyOptions = ['37'.tr, '38'.tr];

  final descriptionController = TextEditingController();
  final List<PlatformFile> pickedFiles = [];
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
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 18.0),
              child: CustomDropDownButton(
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
            ),
            const SizedBox(
              height: 20.0,
            ),
            const MyDivider(horizontalPadding: 0.0,),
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
            const MyDivider(horizontalPadding: 0.0,),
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
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 18.0),
              child: CustomDropDownButton(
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
            ),
            const SizedBox(
              height: 20.0,
            ),
            const MyDivider(horizontalPadding: 0.0,),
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
                      String formattedSize =
                          getFileSizeString(bytes: file.size);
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
            const MyDivider(horizontalPadding: 0.0,),
            /*--------- List of attachment files --------*/
            ...List.generate(
              pickedFiles.length,
              (index) => Padding(
                padding: const EdgeInsetsDirectional.only(
                    start: 18.0, top: 10.0, bottom: 20.0),
                child: FileRow(
                  fileName: pickedFiles[index].name,
                  fileSize: filesSizes[index],
                ),
              ),
            ),
            if (pickedFiles.isEmpty)
              const SizedBox(
                height: 20.0,
              ),
            /*------------ Submit button ----------*/
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 18.0, vertical: 10.0),
              child: CustomButton(
                  buttonText: '40'.tr,
                  borderRadius: 29.0,
                  height: 46.0,
                  onPressed: () {
                    // submit function
                  }),
            ),
            /*--------- Cancel button --------*/
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  start: 18.0, end: 18.0, bottom: 10.0),
              child: CustomButton(
                  // width: 100.0,
                  bgColor: AppColors.redColor.withOpacity(0.9),
                  buttonText: '43'.tr,
                  borderRadius: 29.0,
                  height: 46.0,
                  onPressed: () {
                    // nav to home
                    Get.back();
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
