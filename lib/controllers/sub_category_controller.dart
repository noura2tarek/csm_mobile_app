import 'dart:developer';
import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/models/item_model.dart';

abstract class SubCategoryController extends GetxController {
  // abstract methods here
  getDataOfSubCat({
    required String subCatId,
    required String subCatName,
  });
}

class SubCategoryControllerImp extends SubCategoryController {
  // to get the value of ticket type
  late ChooseTicketTypeControllerImp chooseTicketController;
  //late CategoryControllerImp categoryController;

  //late CreateRequestControllerImp createRequestController;
  String sDigitalCategoryId = "";
  String sDigitalCategoryName = "";
  //String sDigitalSubCategoryId = "";
  //String sDigitalSubCategoryName = "";
  late List<ItemData> itemsList;

  @override
  void onInit() {
    //categoryController = Get.find();
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    chooseTicketController = Get.find();
    itemsList = [];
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
      url: ApiConstants.getItemsOfSubCategory(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request ? "request" : "incident",
      },
      token: pToken,
    ).then((value) {
      // sDigitalSubCategoryId = subCatId;
      // sDigitalSubCategoryName = subCatName;
      print(value.data);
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
          'sDigitalCategoryName': sDigitalCategoryName,
          'sDigitalSubCategoryId': subCatId,
          'sDigitalSubCategoryName': subCatName,
        });
      }

      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  // @override
  // void dispose() {
  //   super.dispose();
  // }
  @override
  void onClose() {
   // categoryController = null;
    itemsList = [];
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    super.onClose();
  }
}
