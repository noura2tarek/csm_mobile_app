import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/request_response_model.dart';
import 'package:csm_app/view/widgets/dialog/custom_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/question_model.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest({required List<QuestionModel> questions});
}

class CreateRequestControllerImp extends CreateRequestController {
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';
  late List<TextEditingController> controllersList;
  late LocaleController localeController;

  @override
  void onInit() {
    super.onInit();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    controllersList = [];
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
        "questionsAndAnswers": (questions != null && questions.isNotEmpty)
            ? questions.map((e) => e.toJson()).toList()
            : [],
      },
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
      token: pToken,
    ).then((value) async {
      // if success
      // Show Dialog submitted successfully
      RequestResponseModel modeledData =
          RequestResponseModel.fromJson(value.data);
      await buildCustomDialog(
        context: Get.context!,
        ticketType: AppStringsEn.request,
        ticketNumber: modeledData.data?.requestNumber ?? "",
        expectedTime: modeledData.data?.expectedTime ?? 0,
      );
      questionsDataModel = [];
      sDigitalCategoryId = '';
      sDigitalSubCategoryId = '';
      sDigitalItemId = '';
      // Nav back to home
      Get.offNamedUntil(AppRoutes.homeLayoutRoute, (route) => false);
      currentIndex = 0;
      update();
    }).catchError((_) {});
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
