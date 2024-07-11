import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:csm_app/view/widgets/create_ticket/cancel_button.dart';
import 'package:csm_app/view/widgets/create_ticket/submit_button.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:csm_app/view/widgets/quick_ticket/custom_drop_down_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// item questions screen
class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  State<CreateRequestScreen> createState() =>
      _CreateRequestScreenState();
}

class _CreateRequestScreenState
    extends State<CreateRequestScreen> {
  // these data from database en as ar
  String laptopValue = "Dell";
  String ramValue = "8 GB";

  List<String> laptopOptions = ["Dell", "hp"];
  List<String> ramOptions = ["8 GB", "4 GB"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppBar(title: '67'.tr),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Padding(
            padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
            child: Text(
              '68'.tr,
              style: const TextStyle(color: AppColors.black),
            ),
          ),
          /*----------- Item Questions -- from database ----------*/
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
            child: Text(
              "What is the Laptop Model?",
              style: AppStyles.poppinsRegularStyle16(),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 18.0),
            child: SizedBox(
              width: double.infinity,
              child: CustomDropDownButton(
                value: laptopValue,
                options: laptopOptions,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      laptopValue = value;
                    });
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
            child: Text(
              "What is the required ram??",
              style: AppStyles.poppinsRegularStyle16(),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 18.0),
            child: SizedBox(
              width: double.infinity,
              child: CustomDropDownButton(
                value: ramValue,
                options: ramOptions,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      ramValue = value;
                    });
                  }
                },
              ),
            ),
          ),
          const Spacer(),
          SubmitButton(
            onPressed: () {
              // submit then back to home
            },
          ),
          // cancel goes back to home
          const Padding(
            padding: EdgeInsetsDirectional.only(bottom: 5.0),
            child: CancelButton(),
          ),
        ],
      ),
    );
  }
}
