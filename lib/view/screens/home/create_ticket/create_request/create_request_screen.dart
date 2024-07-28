import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/sub_category_controller.dart';
import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/create_ticket/cancel_button.dart';
import 'package:csm_app/view/widgets/create_ticket/submit_button.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/create_request_controller.dart';
import '../../../../../data/models/item_question_model.dart';
import '../../../../widgets/create_request/custom_question_column.dart';

class CreateRequestScreen extends StatelessWidget {
  CreateRequestScreen({super.key});

  List<QuestionData> itemQuestionsList = [];
  List<String> questions = [];

  // these data from database en as ar
  String laptopValue = "Dell";
  String ramValue = "8 GB";

  List<String> laptopOptions = ["Dell", "hp"];
  List<String> ramOptions = ["8 GB", "4 GB"];

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp sucCatController = Get.find();
    CreateRequestControllerImp reqController =
        Get.put(CreateRequestControllerImp());
    if (sucCatController.itemQuestionsList!.isNotEmpty) {
      itemQuestionsList = sucCatController.itemQuestionsList!;
      itemQuestionsList.forEach((element) {
        questions.add(element.question ?? "Question text");
      });
    }
    return Scaffold(
      appBar: CustomAppBar(title: '67'.tr),
      body: ConditionalBuilder(
        condition: itemQuestionsList.isNotEmpty,
        builder: (context) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
                child: Text(
                  '68'.tr,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              /*----------- Item Questions  ----------*/
              ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: itemQuestionsList.length,
                // item questions list length
                itemBuilder: (context, index) {
                  return CustomQuestionColumn(
                    questionModel: QuestionModel(
                      questionText: questions[index],
                      answerController: reqController.answerController,
                    ),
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
                  //add request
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
        fallback: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
