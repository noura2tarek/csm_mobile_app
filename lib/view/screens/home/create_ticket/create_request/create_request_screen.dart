import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/category_item_controller.dart';
import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/create_ticket/cancel_button.dart';
import 'package:csm_app/view/widgets/create_ticket/submit_button.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/create_request_controller.dart';
import '../../../../../data/models/item_question_model.dart';
import '../../../../widgets/questions_screen/custom_question_column.dart';
import '../../../../widgets/questions_screen/please_answer_text.dart';

class CreateRequestScreen extends StatelessWidget {
  CreateRequestScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    CreateRequestControllerImp createRequestController =
        Get.put(CreateRequestControllerImp());
    return Scaffold(
      appBar: CustomAppBar(title: '67'.tr),
      body: GetBuilder<CategoryItemControllerImp>(
        builder: (controller) {
          List<QuestionData> itemQuestionsList = [];
          // questions text list
          List<String> questions = [];
          //answers controllers
          List<TextEditingController> controllersList =
              createRequestController.controllersList;
          //questions ids
          List<String> questionsIds = [];
          if (controller.itemQuestionsList.isNotEmpty) {
            itemQuestionsList = controller.itemQuestionsList;
            for (var element in itemQuestionsList) {
              controllersList.add(TextEditingController());
              questions.add(element.question ?? "Question text");
              questionsIds.add(element.id);
            }
          }
          return ConditionalBuilder(
            condition: itemQuestionsList.isNotEmpty,
            builder: (context) => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*----------- Please answer the following questions Text ----------*/
                  PleaseCustomText(text: '68'.tr),
                  /*----------- Item Questions ----------*/
                  Form(
                    key: formKey,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: itemQuestionsList.length,
                      itemBuilder: (context, index) {
                        return CustomQuestionColumn(
                          questionText: questions[index],
                          answerController: controllersList[index],
                        );
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  /*----------- Submit Button ----------*/
                  SubmitButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        //---  fill question data model list --//
                        for (var i = 0; i < itemQuestionsList.length; i++) {
                          createRequestController.questionsDataModel.add(
                              QuestionModel(
                                  questionId: questionsIds[i],
                                  answer: controllersList[i].text));
                        }
                        // add request
                        createRequestController.addRequest(
                          questions: createRequestController.questionsDataModel,
                        );
                      }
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
            fallback: (context) => Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /*----- Confirm Request Text ------*/
                  PleaseCustomText(text: '97'.tr),
                  const SizedBox(height: 10.0),
                  /*----------- Submit Button ----------*/
                  SubmitButton(
                    onPressed: () {
                      // add request with empty questions list
                      createRequestController.addRequest();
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
        },
      ),
    );
  }
}
