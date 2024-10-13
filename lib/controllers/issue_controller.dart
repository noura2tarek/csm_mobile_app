import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import 'category/sub_category_controller.dart';

abstract class IssueController extends GetxController {
  continueMethod({required String issueId, required String issueName});
}

class IssueControllerImp extends IssueController {
  SubCategoryControllerImp subCategoryController = Get.find();
  String sDigitalCategoryId = '';
  String sDigitalCategoryName = '';
  String sDigitalSubCategoryId = '';
  String sDigitalSubCategoryName = '';

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalSubCategoryName = Get.arguments['sDigitalSubCategoryName'];
    super.onInit();
  }

  @override
  continueMethod({required String issueId, required String issueName}) {
    Get.offNamed(AppRoutes.createIncidentRoute, arguments: {
      'sDigitalCategoryId': sDigitalCategoryId,
      'sDigitalCategoryName': sDigitalCategoryName,
      "sDigitalSubCategoryId": sDigitalSubCategoryId,
      "sDigitalSubCategoryName": sDigitalSubCategoryName,
      "sDigitalItemId": issueId,
      "sDigitalItemName": issueName,
    });
  }

  @override
  void onClose() {
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    sDigitalSubCategoryId = '';
    sDigitalSubCategoryName = '';
    super.onClose();
  }
  @override
  void dispose() {
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    sDigitalSubCategoryId = '';
    sDigitalSubCategoryName = '';
    super.dispose();
  }
}
