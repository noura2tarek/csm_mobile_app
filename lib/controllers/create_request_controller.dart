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
import '../core/utils/app_styles.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/question_model.dart';
import '../data/models/request_model.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions});

  //initialize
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

  RequestModel? requestModel;

  @override
  Future addRequest({
    required List<QuestionModel> questions,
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
      requestModel = RequestModel.fromJson(value.data);
      log("request number is ${requestModel!.data!.requestNumber}");
      // if success
      // show  Snack Bar submitted successfully
      Get.snackbar(
        "Success",
        "${requestModel!.message}!",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        titleText: Text(
          "Success",
          style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
        ),
        messageText: Text(
          "${requestModel!.message}!",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 15.0, color: AppColors.black2),
        ),
      );
      log("request submitted successfully");
      questionsDataModel = [];
      log("questions data model list Length is ${questionsDataModel.length}");
      update();
      // then nav back to home
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      log("Error exception is ${error.toString()}");
    });
  }

  // questions text
  List<String> questions = [];

  List<QuestionModel> questionsDataModel = [];
  List<TextEditingController> controllersList = [];

  @override
  init() {
    if (subCategoryControllerImp.itemQuestionsList!.isNotEmpty) {
      itemQuestionsList = subCategoryControllerImp.itemQuestionsList!;
      for (var element in itemQuestionsList) {
        questions.add(element.question ?? "Question text");
      }
    }
    update();
  }

  @override
  dispose() {
    for (var element in controllersList) {
      element.dispose();
    }
    super.dispose();
  }
}

/*  ------- toast ------  */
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
    textColor: AppColors.lightWhite,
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

// cat id : 460df6ed-403f-475a-8135-e30764592b57
//  sub cat id : d3fbd6ef-ba6f-4fe4-a50e-b29d77e328e7
// digital item id: 0d5eabb4-40eb-4cd3-963b-e2e1736a2d4b
