import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/models/category_model.dart';
import '../data/models/item_model.dart';
import '../data/models/item_question_model.dart';

abstract class SubCategoryController extends GetxController {
  // abstract methods here
  getDataOfSubCat({
    required String subCatId,
    required String sDigitalCategoryId,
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
  List<SubCategories> subCategoriesList = [];
  String digitalCategoryId = "";
  List<ItemData> itemsList = [];


  @override
  void onInit() {
    subCategoriesList = [];
    subCategoriesList = Get.arguments['list'];
    digitalCategoryId = Get.arguments['sDigitalCategoryId'];
    super.onInit();
    update();
  }

  // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({
    required String subCatId,
    required String sDigitalCategoryId,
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
        print("number of items is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectCategoryItemRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          'sDigitalSubCategoryId': subCatId,
        });
      } else if (!chooseTicketController.request) {
        print("number of issues is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectIncidentIssueRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          'sDigitalSubCategoryId': subCatId,
        });
      }
    }).catchError((error) {
      print(error.toString());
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
      print("the length of item questions is ${itemQuestionsList?.length}");
      update();
      // nav to questions -- create request details screen
      if (chooseTicketController.request) {
        Get.toNamed(AppRoutes.createRequestRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          "sDigitalSubCategoryId": sDigitalSubCategoryId,
          "sDigitalItemId": itemId,
        });
      } else if (!chooseTicketController.request) {
        Get.toNamed(AppRoutes.issueQuestionsRoute, arguments: {
          'sDigitalCategoryId': sDigitalCategoryId,
          "sDigitalSubCategoryId": sDigitalSubCategoryId,
          "sDigitalItemId": itemId,
        });
      }
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

}
