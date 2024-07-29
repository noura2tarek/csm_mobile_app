import 'package:get/get.dart';
import '../core/utils/app_routes.dart';

abstract class IssueQuestionsController extends GetxController {
continueMethod();
}

class IssueQuestionsControllerImp extends IssueQuestionsController {

  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';
  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    super.onInit();
  }

  @override
  continueMethod() {
    Get.toNamed(AppRoutes.createIncidentRoute, arguments: {
      'sDigitalCategoryId': sDigitalCategoryId,
      "sDigitalSubCategoryId": sDigitalSubCategoryId,
      "sDigitalItemId": sDigitalItemId,
      // questions
    });
  }



}
