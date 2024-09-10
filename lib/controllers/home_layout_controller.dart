import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/models/customer_info_model.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:get/get.dart';
import '../core/services/services.dart';
import '../core/utils/app_routes.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'approvals/approvals_controller.dart';
import 'open_tickets/open_tickets_controller.dart';

abstract class HomeLayoutController extends GetxController {
  // abstract methods here
  goToSearchPage();

  // get customer info in page initialization
  getCustomerInfo();
  goToChatPage();
  changeBottomIndex(int index);
  getAllItems();
}

class HomeLayoutControllerImp extends HomeLayoutController {
  MyServices services = Get.find();

  // LoginControllerImp loginController = Get.find();
  CustomerInfoModel? customerInfoModel;
  String? token = pToken;

  @override
  void onInit() {
    if (customerInfoModel == null) getCustomerInfo();
    Get.put(OpenTicketsControllerImp(), permanent: true);
    Get.put(ApprovalsControllerImp(), permanent: true);
    getAllItems();
    int? index = services.currentIndex;
    if (index == null) {
      currentIndex = 0;
    } else {
      currentIndex = index;
    }
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  goToChatPage() {
    Get.toNamed(AppRoutes.chatFormRoute);
  }

  @override
  changeBottomIndex(int index) {
    currentIndex = index;
    CacheHelper.savaData(key: 'currentIndex', value: index);
    update();
  }

  @override
  getCustomerInfo() {
    DioHelper.getData(
      url: ApiConstants.getCustomerInfoPath,
      // get token from public variable
      token: token,
    ).then((value) {
      customerInfoModel = CustomerInfoModel.fromJson(value.data);
      print("the user name is ${customerInfoModel?.data?.firstName}");
      if (customerInfoModel?.data?.manager == 0) {
        print(" user is not manager");
        isManager = false;
      } else {
        print(" user is  manager");
        isManager = true;
        Get.put(ApprovalsControllerImp(), permanent: true);
      }
      // get from model:
      // get image
      // get first name
      // bool manager
      // company id
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }

  // -- Go to search page method --//
  @override
  goToSearchPage() {
    Get.toNamed(AppRoutes.searchRoute);
  }

  //--- Get all items method ----//
  List<String> stringItems = [];
  ItemModel? itemsModel;

  @override
  getAllItems() {
    DioHelper.getData(
      url: ApiConstants.allItemsPath,
      // get token from public variable
      token: pToken,
    ).then((value) {
      itemsModel = ItemModel.fromJson(value.data);
      final List<ItemData> itemsData = itemsModel!.data!;
      final List<ItemData> itemsOfUserCom = itemsData
          .where((element) =>
              (element.companyId == customerInfoModel?.data?.companyId))
          .toList();
      for (var element in itemsOfUserCom) {
        stringItems.add(element.itemName!);
      }
      print("String items is $stringItems");
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
