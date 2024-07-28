import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/question_model.dart';
import 'package:csm_app/view/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/sub_category_controller.dart';
import '../../../../../data/models/item_question_model.dart';
import '../../../../widgets/create_request/custom_question_column.dart';

class IssueQuestionsScreen extends StatelessWidget {
  IssueQuestionsScreen({super.key});

  late TextEditingController dateController = TextEditingController();
  late TextEditingController answerController = TextEditingController();

  List<QuestionData> itemQuestionsList = [];
  List<String> questions = [];

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp sucCatController = Get.find();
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
        builder: (context) =>  SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 18.0, top: 20.0),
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
                      answerController: answerController,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        fallback: (context) => const Center(child: CircularProgressIndicator(),),
      ),
    );
  }
}
