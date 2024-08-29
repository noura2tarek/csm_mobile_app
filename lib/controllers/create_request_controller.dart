import 'dart:developer';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../core/functions/functions.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/question_model.dart';
import '../view/widgets/default_snack_bar.dart';
import 'open_tickets/open_tickets_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions});
}

class CreateRequestControllerImp extends CreateRequestController {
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
  // Add request method //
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
        "questionsAndAnswers": [],
        // "questionsAndAnswers": (questions != null)
        //     ? questions.map((e) => e.toJson()).toList()
        //     : [],
      },
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      token: pToken,
    ).then((value) {
      // if success
      // call open tickets again
      openTicketsController.getOpenTickets();
      // show  Snack Bar submitted successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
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

  // questions text
  // List<String> questions = [];
  List<QuestionModel> questionsDataModel = [];

  @override
  dispose() {
    for (var element in controllersList) {
      element.dispose();
    }
    sDigitalSubCategoryId = '';
    sDigitalCategoryId = '';
    sDigitalItemId = '';
    super.dispose();
  }

  @override
  void onClose() {
    for (var element in controllersList) {
      element.dispose();
    }
    questionsDataModel = [];
    sDigitalSubCategoryId = '';
    sDigitalCategoryId = '';
    sDigitalItemId = '';
    super.onClose();
  }

  @override
  InternalFinalCallback<void> get onDelete {
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    return super.onDelete;
  }
}
