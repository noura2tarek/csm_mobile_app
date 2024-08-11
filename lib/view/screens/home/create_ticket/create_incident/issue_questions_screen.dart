// import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
// import 'package:csm_app/view/widgets/custom_appBar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../../controllers/sub_category_controller.dart';
// import '../../../../../data/models/item_question_model.dart';
// import '../../../../widgets/choose_ticket_type/continue_button.dart';
// import '../../../../widgets/questions_screen/custom_question_column.dart';
// import '../../../../widgets/questions_screen/please_answer_text.dart';
//
// class IssueQuestionsScreen extends StatelessWidget {
//   const IssueQuestionsScreen({super.key});
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     SubCategoryControllerImp sucCatController = Get.find();
//     late TextEditingController dateController = TextEditingController();
//     late TextEditingController answerController = TextEditingController();
//
//     List<QuestionData> itemQuestionsList = [];
//     List<String> questions = [];
//    // IssueQuestionsControllerImp issueQuestionsController = Get.put(IssueQuestionsControllerImp());
//    //  if (sucCatController.itemQuestionsList!.isNotEmpty) {
//    //    itemQuestionsList = sucCatController.itemQuestionsList!;
//    //    for (var element in itemQuestionsList) {
//    //      questions.add(element.question ?? "Question text");
//    //    }
//    //  }
//     return Scaffold(
//       appBar: CustomAppBar(title: '65'.tr),
//       body: ConditionalBuilder(
//         condition: itemQuestionsList.isNotEmpty,
//         builder: (context) => SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /*----------- Please answer the following Text ----------*/
//                PleaseCustomText(text: '68'.tr),
//               /*----------- Item Questions  ----------*/
//               ListView.builder(
//                 shrinkWrap: true,
//                 scrollDirection: Axis.vertical,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: itemQuestionsList.length,
//                 // item questions list length
//                 itemBuilder: (context, index) {
//                   return CustomQuestionColumn(
//                     questionText: questions[index],
//                     answerController: answerController,
//                   );
//                 },
//               ),
//               /*------------------Continue Button -------------*/
//               ContinueButton(onPressed: () {
//               //  issueQuestionsController.continueMethod();
//               }),
//             ],
//           ),
//         ),
//         fallback: (context) => const Center(
//           child: CircularProgressIndicator(),
//         ),
//       ),
//     );
//   }
// }
