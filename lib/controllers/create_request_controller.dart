import 'dart:developer';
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
 //late CategoryItemControllerImp categoryItemController;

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
    // print("digital category id is $sDigitalCategoryId");
    // print("digital sub category id is $sDigitalSubCategoryId");
    // print("digital item id is $sDigitalItemId");
    controllersList = [];
    openTicketsController = Get.find();
    localeController = Get.find();
    
  }

  // d category one id b4d8d1db-7214-4451-8e02-8d11c21925d9
  // sub cat one id is  73b9aa56-e41a-400e-b307-18c3e8f0f707
  // item two id is 6ab6d5cb-9cb4-4113-8640-888b24b201b9
  // item one is f1841e5c-6707-44e0-af34-a7c90df12735
 
  // Digital Category Two id is  61f985fa-f433-4f9a-9c7e-a11cf44467db
  // sub cat two id is ccf19a21-1343-4306-b94c-6cedab529710
  // item three id is  4f1e5e33-c26d-4797-861d-61d2e45bca5c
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
      // call open tickets again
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

  @override
  InternalFinalCallback<void> get onDelete {
   // categoryItemController = null;
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    return super.onDelete;
  }
}


// cat id : 460df6ed-403f-475a-8135-e30764592b57
//  sub cat id : d3fbd6ef-ba6f-4fe4-a50e-b29d77e328e7
// digital item id: 0d5eabb4-40eb-4cd3-963b-e2e1736a2d4b
