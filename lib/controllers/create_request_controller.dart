import 'package:csm_app/data/models/item_question_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'auth/login_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest(
      {required String digitalCategoryId,
      required String digitalSubCategoryId,
      required String digitalItemId});

}

class CreateRequestControllerImp extends CreateRequestController {
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  late ItemQuestionModel itemQuestionModel;
  late List<QuestionData> questionsList;
  late TextEditingController dateController ;
  late TextEditingController answerController;

  @override
  void onInit() {
    dateController = TextEditingController();
    answerController = TextEditingController();
    super.onInit();
  }

  @override
  addRequest(
      {required String digitalCategoryId,
      required String digitalSubCategoryId,
      required String digitalItemId}) {
    DioHelper.postData(
      url: "http://localhost:5000/api/v1/request/addRequest",
      data: {
        "digitalCategoryId": digitalCategoryId,
        "digitalSubCategoryId": digitalSubCategoryId,
        "digitalItemId": digitalItemId,
        "questionsAndAnswers": questionsList.map((element) {
          element.toJson();
        }).toList(),
      },
      token: loginControllerImp.loginToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      update();
      // nav to questions -- create request details screen
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      print(error.toString());
    });
  }
}
