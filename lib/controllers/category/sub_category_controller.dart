import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/item_model.dart';

abstract class SubCategoryController extends GetxController {
  // Abstract methods here
  getDataOfSubCat({
    required String subCatId,
    required String subCatName,
  });
}

class SubCategoryControllerImp extends SubCategoryController {
  // To get the value of ticket type
  late ChooseTicketTypeControllerImp chooseTicketController;

  String sDigitalCategoryId = "";
  String sDigitalCategoryName = "";
  late List<ItemData> itemsList;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    chooseTicketController = Get.find();
    itemsList = [];
    super.onInit();
    update();
  }

  bool isLoading = false;

  // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({
    required String subCatId,
    required String subCatName,
  }) {
    isLoading = true;
    if (chooseTicketController.request) {
      Get.offNamed(AppRoutes.selectCategoryItemRoute, arguments: {
        'sDigitalCategoryId': sDigitalCategoryId,
        'sDigitalSubCategoryId': subCatId,
      });
    } else if (!chooseTicketController.request) {
      Get.offNamed(AppRoutes.selectIncidentIssueRoute, arguments: {
        'sDigitalCategoryId': sDigitalCategoryId,
        'sDigitalCategoryName': sDigitalCategoryName,
        'sDigitalSubCategoryId': subCatId,
        'sDigitalSubCategoryName': subCatName,
      });
    }
    DioHelper.getData(
      url: ApiConstants.getItemsOfSubCategory(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request ? "request" : "incident",
      },
      token: pToken,
    ).then((value) {
      isLoading = false;
      itemsList = ItemModel.fromJson(value.data).data!;
      update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  @override
  void onClose() {
    itemsList = [];
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    super.onClose();
  }
  @override
  void dispose() {
    sDigitalCategoryId = '';
    sDigitalCategoryName = '';
    super.dispose();
  }
}
