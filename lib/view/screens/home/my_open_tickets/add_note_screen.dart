import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../core/functions/functions.dart';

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
            onPressed: () {},
            icon: const Icon(
              Icons.check_circle_outline,
              color: AppColors.white,
            ),
          ),
          /*---------------  Attach Icon Button  ----------------*/
          IconButton(
            onPressed: () {
              // pick file from phone
              pickFile();
            },
            icon: const Icon(Icons.attach_file_outlined),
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
                  hintStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: AppColors.lightGrey, fontSize: 16.0),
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
