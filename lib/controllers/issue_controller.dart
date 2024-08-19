import 'package:csm_app/controllers/sub_category_controller.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';

abstract class IssueController extends GetxController {
  continueMethod({required String issueId, required String issueName});
}

class IssueControllerImp extends IssueController {
  SubCategoryControllerImp subCategoryController = Get.find();
  String sDigitalCategoryId = '';
  String sDigitalCategoryName = '';
  String sDigitalSubCategoryId = '';
  String sDigitalSubCategoryName = '';
  
  //issue 
 // String sDigitalItemId = '';
 // String sDigitalItemName = '';
  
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
    Get.toNamed(AppRoutes.createIncidentRoute, arguments: {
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
}
