import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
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
  });

  getItemQuestions({required String itemId});
}

class SubCategoryControllerImp extends SubCategoryController {
  // to get the value of ticket type
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();
  List<SubCategories> subCategoriesList = [];

  List<ItemData> itemsList = [];

  @override
  void onInit() {
    subCategoriesList = [];
    subCategoriesList = Get.arguments['list'];
    super.onInit();
    update();
  }

  // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({required String subCatId}) {
    DioHelper.getData(
      url: ApiConstants.getItemsOfSubCategories(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request ? "request" : "incident",
      },
      // use token from public variables
      token:
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjlhZDZhMmMwLTI2ZGYtNDMxZC04NjRiLWYzNzk1NzM3MDcxYyIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjIxODIxODEsImV4cCI6MTcyOTk1ODE4MX0.x7Wq8epnOOiv44CwlsruzbIMQBm8_kV-MIGm4JaWAUY",
    ).then((value) {
      itemsList = ItemModel.fromJson(value.data).data!;
      update();
      if (chooseTicketController.request) {
        print("number of items is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectCategoryItemRoute);
      } else if (!chooseTicketController.request) {
        print("number of issues is ${itemsList.length}");
        Get.toNamed(AppRoutes.selectIncidentIssueRoute);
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
  getItemQuestions({required String itemId}) {
    DioHelper.getData(
      url: ApiConstants.getItemQuestions,
      query: {
        "itemId": itemId,
      },
      // get token from public variables
      token:
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjlhZDZhMmMwLTI2ZGYtNDMxZC04NjRiLWYzNzk1NzM3MDcxYyIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjIxODIxODEsImV4cCI6MTcyOTk1ODE4MX0.x7Wq8epnOOiv44CwlsruzbIMQBm8_kV-MIGm4JaWAUY",
    ).then((value) {
      itemQuestionModel = ItemQuestionModel.fromJson(value.data);
      itemQuestionsList = itemQuestionModel?.data!;
      print("the length of item questions is ${itemQuestionsList?.length}");
      update();
      // nav to questions -- create request details screen
      if (chooseTicketController.request) {
        Get.toNamed(AppRoutes.createRequestRoute);
      } else if (!chooseTicketController.request) {
        Get.toNamed(AppRoutes.issueQuestionsRoute);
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
