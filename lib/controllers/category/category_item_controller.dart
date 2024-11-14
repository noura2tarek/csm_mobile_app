import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/item_question_model.dart';

abstract class CategoryItemController extends GetxController {
  // get item questions
  getItemQuestions({required String itemId});
}

class CategoryItemControllerImp extends CategoryItemController {
  late String sDigitalCategoryId;
  late String sDigitalSubCategoryId;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    super.onInit();
  }

  //-------------- Get Item Questions ---------------//
  late ItemQuestionModel itemQuestionModel;
  late List<QuestionData> itemQuestionsList;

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
      itemQuestionsList = itemQuestionModel.data!;
      update();
      // nav to questions -- create request screen
      Get.offNamed(AppRoutes.createRequestRoute, arguments: {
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
    }).catchError((error) {});
  }

  @override
  void dispose() {
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    super.dispose();
  }

  @override
  void onClose() {
    sDigitalCategoryId = '';
    sDigitalSubCategoryId = '';
    super.onClose();
  }
}
