import 'dart:developer';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/item_question_model.dart';


abstract class CategoryItemController extends GetxController {
  // get item questions
  getItemQuestions({required String itemId});
}

class CategoryItemControllerImp extends CategoryItemController {
  //late SubCategoryControllerImp subCategoryController;
  late String sDigitalCategoryId;
  late String sDigitalSubCategoryId;
  //late String sDigitalItemId;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    super.onInit();
  }

  ////------------ Get Item Questions -------------/////
  late ItemQuestionModel itemQuestionModel;
  late List<QuestionData> itemQuestionsList;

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
      //sDigitalItemId = itemId;
      print(value.data);
      itemQuestionModel = ItemQuestionModel.fromJson(value.data);
      itemQuestionsList = itemQuestionModel.data!;
      log("the length of item questions is ${itemQuestionsList.length}");
      update();
      Get.toNamed(AppRoutes.createRequestRoute, arguments: {
        'sDigitalCategoryId': sDigitalCategoryId,
        "sDigitalSubCategoryId": sDigitalSubCategoryId,
        "sDigitalItemId": itemId,
      });
      // nav to questions -- create request details screen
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
    // subCategoryController = null;
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    super.dispose();
  }

  @override
  void onClose() {
    // subCategoryController = null;
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    super.onClose();
  }

  @override
  InternalFinalCallback<void> get onDelete {
    // subCategoryController = null;
    return super.onDelete;
  }
}
