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
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();

  //late CreateRequestControllerImp createRequestController;
  String sDigitalCategoryId = "";
  String sDigitalCategoryName = "";
  late List<ItemData> itemsList;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    itemsList = [];
    //createRequestController = Get.put(CreateRequestControllerImp());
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
      sDigitalCategoryId = '';
      sDigitalCategoryName = '';
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  @override
  void dispose() {
    itemsList = [];
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    super.dispose();
  }
  @override
  void onClose() {
    itemsList = [];
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    super.onClose();
  }
}
