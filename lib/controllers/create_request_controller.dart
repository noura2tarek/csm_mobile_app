import 'dart:developer';
import 'package:csm_app/controllers/sub_category_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/item_question_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../core/utils/app_colors.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/question_model.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions, String? questionId});

  //initialze
  init();
}

class CreateRequestControllerImp extends CreateRequestController {
  SubCategoryControllerImp subCategoryControllerImp = Get.find();

  // late TextEditingController dateController;
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';

  List<QuestionData> itemQuestionsList = [];

  @override
  void onInit() {
    // dateController = TextEditingController();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    init();
    super.onInit();
  }

  @override
  Future addRequest({
    required List<QuestionModel> questions,
    String? questionId,
  }) async {
    DioHelper.postData(
      url: ApiConstants.addRequestPath,
      data: {
        "digitalCategoryId": sDigitalCategoryId,
        "digitalSubCategoryId": sDigitalSubCategoryId,
        "digitalItemId": sDigitalItemId,
        "questionsAndAnswers": questions.map((e) => e.toJson()).toList(),
      },
      token: pToken,
    ).then((value) {
      log("${value.statusCode}");
      // if success
      // show  toast submitted successfully then
      // nav back to home
      showToast(message: value.data['message'], state: ToastStates.SUCCESS);
      log("request submitted successfully");
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      update();
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      log("Error exception is ${error.toString()}");
    });
  }

  // questions text
  List<String> questions = [];

  @override
  init() {
    if (subCategoryControllerImp.itemQuestionsList!.isNotEmpty) {
      itemQuestionsList = subCategoryControllerImp.itemQuestionsList!;
      itemQuestionsList.forEach((element) {
        questions.add(element.question ?? "Question text");
      });
    }
    update();
  }

  @override
  dispose() {
    //dateController.dispose();
    super.dispose();
  }
}

///////////toast//////////
void showToast({
  required String message,
  required ToastStates state,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 2,
    backgroundColor: chooseToastColor(state),
    textColor: AppColors.black,
    fontSize: 16.0,
  );
}

enum ToastStates { SUCCESS, WARNING, ERROR, NOTIFY }

Color chooseToastColor(ToastStates state) {
  late Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = Colors.green;
      break;
    case ToastStates.WARNING:
      color = Colors.amber;
      break;
    case ToastStates.ERROR:
      color = Colors.red;
      break;
    case ToastStates.NOTIFY:
      color = Colors.grey;
      break;
  }
  return color;
}
