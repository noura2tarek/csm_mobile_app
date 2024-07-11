import 'package:csm_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/app_styles.dart';

// use GETX
class AddNoteScreen extends StatelessWidget {
  AddNoteScreen({super.key});

  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '69'.tr,
        ),
        actions: [
          IconButton(
            onPressed: () {
              // get back from add note screen
              Get.back();
            },
            icon: const Icon(
              Icons.cancel_outlined,
              color: Colors.white,
            ),
          ),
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
        ],
      ),
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              /*------------------  Note TextField  --------------------*/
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
