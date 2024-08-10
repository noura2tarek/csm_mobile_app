import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/app_routes.dart';
import '../core/values/values.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/models/item_question_model.dart';

abstract class CategoryItemController extends GetxController {
//  continueMethod({required String issueId, required String issueName});

  // get item questions
  getItemQuestions(
      {required String itemId});
}

class CategoryItemControllerImp extends CategoryItemController {
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    super.onInit();
  }

  ////------------ Get Item Questions -------------/////
  ItemQuestionModel? itemQuestionModel;
  List<QuestionData>? itemQuestionsList;

  // or issueQuestionsList from the same method and API
  @override
  getItemQuestions({
    required String itemId,
  }) {
    DioHelper.getData(
      url: ApiConstants.getItemQuestions(id: itemId),
      // get token from public variables
      token: pToken,
    ).then((value) {
      itemQuestionModel = ItemQuestionModel.fromJson(value.data);
      itemQuestionsList = itemQuestionModel?.data!;
      log("the length of item questions is ${itemQuestionsList?.length}");
      update();
      if (itemQuestionsList != null && itemQuestionsList!.isNotEmpty) {
        Get.toNamed(AppRoutes.createRequestRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          "sDigitalSubCategoryId": sDigitalSubCategoryId,
          "sDigitalItemId": itemId,
        });
      } else {
        Get.defaultDialog(
          title: "Confirm Request",
          middleText: "Please confirm the operation",
          barrierDismissible: false,
          confirm: MaterialButton(
            height: 50.0,
            onPressed: () {
              // createRequestController.addRequest(questions: []);
            },
            color: AppColors.primaryColor,
            child: const Text(
              "Submit",
              style: TextStyle(
                fontSize: 15.0,
                color: AppColors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        );
        // nav to questions -- create request details screen

        //  else if (!chooseTicketController.request) {
        //   Get.toNamed(AppRoutes.issueQuestionsRoute, arguments: {
        //     'sDigitalCategoryId': sDigitalCategoryId,
        //     "sDigitalSubCategoryId": sDigitalSubCategoryId,
        //     "sDigitalItemId": itemId,
        //   });
        // }
      }
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  void onClose() {
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    super.onClose();
  }
}
