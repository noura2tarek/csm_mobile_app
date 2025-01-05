import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/data/models/customer_info_model.dart';
import 'package:csm_app/data/models/item_model.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../core/functions/functions.dart';
import '../../core/services/services.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../view/widgets/default_snack_bar.dart';
import '../approvals/approvals_controller.dart';

abstract class HomeLayoutController extends GetxController {
  // abstract methods here
  // get customer info  & all items in page initialization
  getCustomerInfo();

  getAllItems();

  goToSearchPage();

  goToChatPage();

  changeBottomIndex(int index);

  Future<void> checkInternet();
}

class HomeLayoutControllerImp extends HomeLayoutController {
  late MyServices services;
  CustomerInfoModel? customerInfoModel;
  late ApprovalsControllerImp approvalsController;
  bool isManagerV = false;

  @override
  void onInit() {
    services = Get.find();
    int? index = services.currentIndex;
    isManagerV = false;
    if (index == null) {
      currentIndex = 0;
    } else {
      currentIndex = index;
    }
    checkInternet();
    approvalsController = Get.put(ApprovalsControllerImp(), permanent: false);
    super.onInit();
  }

  //Internet Connection Checker
  @override
  Future<void> checkInternet() async {
    //check internet
    bool connection = await InternetConnectionChecker().hasConnection;
    if (connection == true) {
      if (pToken.isNotEmpty) {
        getCustomerInfo();
        getAllItems();
      }
    } else {
      Get.closeAllSnackbars();
      defaultSnackBar(
        message: '152'.tr,
        color: chooseToastColor(ToastStates.NOTIFY),
      );
    }
  }

  @override
  goToChatPage() {
    Get.toNamed(AppRoutes.chatFormRoute);
  }

  @override
  changeBottomIndex(int index) {
    currentIndex = index;
    CacheHelper.savaData(key: AppStringsEn.currentIndexKey, value: index);
    update();
  }

  @override
  getCustomerInfo() {
    DioHelper.getData(
      url: ApiConstants.getCustomerInfoPath,
      // get token from public variable
      token: pToken,
    ).then((value) {
      customerInfoModel = CustomerInfoModel.fromJson(value.data);
      if (customerInfoModel?.data?.manager == 0) {
        isManagerV = false;
        isManager = false;
        print('is manager public is $isManager');
        print('is manager is $isManagerV');
        print('user is not manager');
      } else {
        isManagerV = true;
        isManager = true;
        print('is manager public is $isManager');
        print('is manager is $isManagerV');
        print('user is manager');
        approvalsController.getApprovals();
        update();
      }
      update();
      // get from model:
      // get image
      // get first name
      // bool manager
      // company id
    }).catchError((error) {
      //log(error.toString());
    });
  }

  // -- Go to search page method --//
  @override
  goToSearchPage() {
    Get.toNamed(AppRoutes.searchRoute);
  }

  //--- Get all items method ----//
  // To filter items on search and highlight text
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
      final List<ItemData> itemsOfUserCom = itemsData;
      for (var element in itemsOfUserCom) {
        stringItems.add(element.itemName!);
      }
      update();
    }).catchError((error) {
      //log(error.toString());
    });
  }
}
