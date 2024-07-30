import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/item_question_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/question_model.dart';
import 'auth/login_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({
    required List<QuestionModel> questions,
  });
}
//Add Request Note Body :
// requestId, authorId, noteTxt
// + noteAttachement (file)
class CreateRequestControllerImp extends CreateRequestController {
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  late ItemQuestionModel itemQuestionModel;
  late List<QuestionData> questionsList;
  late TextEditingController dateController;
  late TextEditingController answerController;
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';

  @override
  void onInit() {
    dateController = TextEditingController();
    answerController = TextEditingController();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    super.onInit();
  }

  @override
  addRequest({
    required List<QuestionModel> questions,
  }) {
    DioHelper.postData(
      url: ApiConstants.addRequestPath,
      data: {
        "digitalCategoryId": sDigitalCategoryId,
        "digitalSubCategoryId": sDigitalSubCategoryId,
        "digitalItemId": sDigitalItemId,
        "questionsAndAnswers": questions.map((element) {
          element.toJson();
        }).toList(),
      },
      token: loginControllerImp.loginToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      update();
      // if success
      // show alert dialog submitted successfully then
      // nav back to home
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  dispose() {
    dateController.dispose();
    answerController.dispose();
    super.dispose();
  }
}
