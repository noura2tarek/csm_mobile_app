import 'package:csm_app/core/utils/app_styles.dart';
import 'package:csm_app/view/widgets/create_ticket/cancel_button.dart';
import 'package:csm_app/view/widgets/create_ticket/submit_button.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widgets/create_request/custom_date_selector.dart';

// item questions screen
// make with  Getx
class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  // these data from database en as ar
  String laptopValue = "Dell";
  String ramValue = "8 GB";

  List<String> laptopOptions = ["Dell", "hp"];
  List<String> ramOptions = ["8 GB", "4 GB"];
  late TextEditingController dateController;

  @override
  void initState() {
    super.initState();
    dateController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '67'.tr),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
              child: Text(
                '68'.tr,
                style: AppStyles.poppinsRegularStyle17,
              ),
            ),
            /*----------- Item Questions -- from database ----------*/
            ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              // item questions list length
              itemBuilder: (context, index) {
                return CustomDatePicker(
                  controller: dateController,
                  questionText: 'What is the delivery date?',
                );
              },
            ),
            const SizedBox(
              height: 15.0,
            ),
            /*----------- Submit Button ----------*/
            SubmitButton(
              onPressed: () {
                // submit then back to home
              },
            ),
            /*----------- Cancel Button ----------*/
            // cancel goes back to home
            const Padding(
              padding: EdgeInsetsDirectional.only(bottom: 5.0),
              child: CancelButton(),
            ),
          ],
        ),
      ),
    );
  }
}
