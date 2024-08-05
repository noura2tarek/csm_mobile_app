import 'dart:developer';
import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/models/item_model.dart';
import '../data/models/item_question_model.dart';

abstract class SubCategoryController extends GetxController {
  // abstract methods here
  getDataOfSubCat({
    required String subCatId,
    required String subCatName,
  });

  getItemQuestions({
    required String itemId,
    required String sDigitalCategoryId,
    required String sDigitalSubCategoryId,
  });

}

class SubCategoryControllerImp extends SubCategoryController {
  // to get the value of ticket type
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();
  String sDigitalCategoryId = "";
  String sDigitalCategoryName = "";
  List<ItemData> itemsList = [];


  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    super.onInit();
    update();
  }

  // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({
    required String subCatId,
    required String subCatName,
  }) {
    DioHelper.getData(
      url: ApiConstants.getItemsOfSubCategories(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request ? "request" : "incident",
      },
      token: pToken,
    ).then((value) {
      itemsList = ItemModel.fromJson(value.data).data!;
      update();
      if (chooseTicketController.request) {
        log("number of items is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectCategoryItemRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          'sDigitalSubCategoryId': subCatId,
        });
      } else if (!chooseTicketController.request) {
        log("number of issues is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectIncidentIssueRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          'sDigitalCategoryName' : sDigitalCategoryName,
          'sDigitalSubCategoryId': subCatId,
          'sDigitalSubCategoryName': subCatName,
        });
      }
    }).catchError((error) {
      log(error.toString());
    });
  }

  ////------------ Get Item Questions -------------/////
  ItemQuestionModel? itemQuestionModel;
  List<QuestionData>? itemQuestionsList;

  // or issueQuestionsList from the same method and API
  @override
  getItemQuestions({
    required String itemId,
    required String sDigitalCategoryId,
    required String sDigitalSubCategoryId,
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
      // nav to questions -- create request details screen
        Get.toNamed(AppRoutes.createRequestRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          "sDigitalSubCategoryId": sDigitalSubCategoryId,
          "sDigitalItemId": itemId,
        });
      //  else if (!chooseTicketController.request) {
      //   Get.toNamed(AppRoutes.issueQuestionsRoute, arguments: {
      //     'sDigitalCategoryId': sDigitalCategoryId,
      //     "sDigitalSubCategoryId": sDigitalSubCategoryId,
      //     "sDigitalItemId": itemId,
      //   });
      // }
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

}
