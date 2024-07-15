import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../core/functions/functions.dart';
import '../../../../core/utils/app_styles.dart';

DateFormat dateFormat = DateFormat().add_yMd();

// use GETX
class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final TextEditingController noteController = TextEditingController();
  final List<PlatformFile> pickedFiles = [];
  final List<String> filesSizes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '69'.tr,
        actions: [
          IconButton(
            onPressed: () {
              //   add note function
              // cubit.insertToDatabase(
              //   note: Note(
              //     title: titleController.text,
              //     content: contentController.text,
              //   ),
              // );
              // Navigator.pop(context);
            },
            icon: const Icon(
              Icons.check_circle_outline,
              color: AppColors.white,
            ),
          ),
          /*---------------  Attach Icon Button  ----------------*/
          IconButton(
            onPressed: () {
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
            icon: const Icon( Icons.attach_file_outlined),
          ),
        ],
      ),
      bottomNavigationBar: Text(
        dateFormat.format(DateTime.now()),
        style: AppStyles.poppinsRegularStyle16(color: AppColors.grey2),
        textAlign: TextAlign.center,
      ),
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              /*----------------  Note TextField  ------------------*/
              TextField(
                maxLines: 1,
                keyboardType: TextInputType.text,
                controller: noteController,
                decoration: InputDecoration(
                  hintText: "Type your comments here",
                  hintStyle: AppStyles.poppinsRegularStyle16(
                      color: AppColors.lightGrey),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
