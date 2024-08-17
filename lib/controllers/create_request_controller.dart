import 'dart:developer';
import 'package:csm_app/controllers/category_item_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../core/functions/functions.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/app_styles.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/question_model.dart';
import '../data/models/request_model.dart';
import 'open_tickets/open_tickets_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions});
}

class CreateRequestControllerImp extends CreateRequestController {
  CategoryItemControllerImp categoryItemController = Get.find();

  // late TextEditingController dateController;
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';
  late List<TextEditingController> controllersList;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  @override
  void onInit() {
    // dateController = TextEditingController();
    super.onInit();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    print("digital category id is $sDigitalCategoryId");
    print("digital sub category id is $sDigitalSubCategoryId");
    print("digital item id is $sDigitalItemId");
    controllersList = [];
    openTicketsController = Get.find();
    localeController = Get.find();
  }

  // d category one id -c5b9b56e-0acf-4d7f-95a9-bd4e3535cead
  // sub cat one id is  5e697f39-bade-4027-9203-cb2b628445a2
  // item two id is 461d6d23-2975-478c-b51c-b19be8200227
  // item one is 4f1c7040-59b6-463a-bb3b-bbc0d4015dbd

  // Digital Category Two id is  fa371c09-fc5c-40e2-8799-719246dda86a
  // sub cat two id is 493997b6-f0a7-47e8-8799-f53ada402f75
  // item three id is a7aa8f92-e6e4-4984-b291-e64aa1793544
  // Add request method //
  RequestModel? requestModel;

  @override
  Future addRequest({
    List<QuestionModel>? questions,
  }) async {
    DioHelper.postData(
      url: ApiConstants.addRequestPath,
      data: {
        "digitalCategoryId": sDigitalCategoryId,
        "digitalSubCategoryId": sDigitalSubCategoryId,
        "digitalItemId": sDigitalItemId,
        "questionsAndAnswers": (questions != null)
            ? questions.map((e) => e.toJson()).toList()
            : [],
      },
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      token: pToken,
    ).then((value) {
      requestModel = RequestModel.fromJson(value.data);
      log("request number is ${requestModel!.data!.requestNumber}");
      // if success
      // call open tickets again -- Make it stream
      openTicketsController.getOpenTickets();
      // show  Snack Bar submitted successfully
      Get.snackbar(
        "",
        "${requestModel!.message}!",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        messageText: Text(
          "${requestModel!.message}!",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
      );
      log("questions data model list Length is ${questionsDataModel.length}");
      questionsDataModel = [];
      log("questions data model list Length is ${questionsDataModel.length}");
      sDigitalCategoryId = '';
      sDigitalSubCategoryId = '';
      sDigitalItemId = '';
      update();
      // then nav back to home
      Get.offAllNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      log("Error exception is ${error.toString()}");
      sDigitalCategoryId = '';
      sDigitalSubCategoryId = '';
      sDigitalItemId = '';
      update();
    });
  }

  //-- Get item Questions List --//
  // questions text
  // List<String> questions = [];
  List<QuestionModel> questionsDataModel = [];

  //List<QuestionData> itemQuestionsList = [];
  // @override
  // init() {
  //   // if (categoryItemController.itemQuestionsList!.isNotEmpty) {
  //   //   itemQuestionsList = categoryItemController.itemQuestionsList!;
  //   //   for (var element in itemQuestionsList) {
  //   //     questions.add(element.question ?? "Question text");
  //   //   }
  //   // }
  //   // update();
  // }

  @override
  dispose() {
    for (var element in controllersList) {
      element.dispose();
    }
    sDigitalSubCategoryId = '';
    sDigitalCategoryId = '';
    sDigitalItemId = '';
    // itemQuestionsList = [];
    super.dispose();
  }

  @override
  void onClose() {
    for (var element in controllersList) {
      element.dispose();
    }
    //itemQuestionsList = [];
    questionsDataModel = [];
    sDigitalSubCategoryId = '';
    sDigitalCategoryId = '';
    sDigitalItemId = '';
    super.onClose();
  }
}

// cat id : 460df6ed-403f-475a-8135-e30764592b57
//  sub cat id : d3fbd6ef-ba6f-4fe4-a50e-b29d77e328e7
// digital item id: 0d5eabb4-40eb-4cd3-963b-e2e1736a2d4b
