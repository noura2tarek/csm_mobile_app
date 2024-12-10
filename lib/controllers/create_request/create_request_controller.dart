import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_routes.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/question_model.dart';
import '../../view/widgets/default_snack_bar.dart';
import '../open_tickets/open_tickets_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions});
}

class CreateRequestControllerImp extends CreateRequestController {
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';
  late List<TextEditingController> controllersList;
  late OpenTicketsControllerImp openTicketsController;
  late LocaleController localeController;

  @override
  void onInit() {
    super.onInit();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    controllersList = [];
    openTicketsController = Get.find<OpenTicketsControllerImp>();
    localeController = Get.find<LocaleController>();
  }

  //-- Add request method --//
  @override
  addRequest({
    List<QuestionModel>? questions,
  }) {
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
      // if success
      // show  Snack Bar submitted successfully
      defaultSnackBar(
          message: "${value.data['message']}",
          color: chooseToastColor(ToastStates.SUCCESS));
      questionsDataModel = [];
      sDigitalCategoryId = '';
      sDigitalSubCategoryId = '';
      sDigitalItemId = '';
      // Nav back to home
      Get.offAllNamed(AppRoutes.homeLayoutRoute);
      // then Get open tickets again
      openTicketsController.getOpenTickets();
      currentIndex = 0;
      update();
    }).catchError((error) {});
  }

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
}
