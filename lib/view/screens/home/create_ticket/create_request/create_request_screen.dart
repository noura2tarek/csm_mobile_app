import 'dart:developer';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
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

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
        Get.put(CreateRequestControllerImp());
    return Scaffold(
      appBar: CustomAppBar(title: '67'.tr),
      body: GetBuilder<CreateRequestControllerImp>(
        builder: (controller) {
          List<QuestionData> itemQuestionsList = [];
          List<String> questions = [];
          //answers controllers
          List<TextEditingController> controllersList = controller.controllersList;
          //questions ids
          List<String> questionsIds = [];
          if (controller.itemQuestionsList.isNotEmpty) {
            itemQuestionsList = controller.itemQuestionsList;
            // questions text list
            questions = controller.questions;
            for (var element in itemQuestionsList) {
              controllersList.add(TextEditingController());
              questionsIds.add(element.id);
            }
          }
          return ConditionalBuilder(
            condition: itemQuestionsList.isNotEmpty,
            builder: (context) => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                        start: 18.0, top: 20.0),
                    child: Text(
                      '68'.tr,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  /*----------- Item Questions  ----------*/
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
                          controller.questionsDataModel.add(QuestionModel(
                              questionId: questionsIds[i],
                              answer: controllersList[i].text));
                        }
                        log("questions data model list Length is ${controller.questionsDataModel.length}");
                        // submit then show alert dialog submitted successfully
                        // add request
                        controller.addRequest(
                          questions: controller.questionsDataModel,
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
            fallback: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
