import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:csm_app/data/models/cutomer_info_model.dart';
import 'package:get/get.dart';
import '../core/services/services.dart';
import '../core/utils/app_routes.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class HomeLayoutController extends GetxController {
  // abstract methods here
  // go to search page ()
  // get customer info in page initialization
  getCustomerInfo();
  goToChatPage();
  changeBottomIndex(int index);
}

class HomeLayoutControllerImp extends HomeLayoutController {
  MyServices services = Get.find();
  //LoginControllerImp loginController = Get.find();
  CustomerInfoModel? customerInfoModel;
  String? token = pToken;
  int currentIndexx = currentIndex;

  @override
  void onInit() {
    super.onInit();
    getCustomerInfo();
    int? index = services.currentIndex;
    if (index == null) {
      currentIndexx = currentIndex;
      currentIndex = 0;
    } else {
      currentIndexx = index;
      currentIndex = index;
    }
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
    currentIndexx = index;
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
      print("the user name is ${customerInfoModel?.data?.fullName}");
      if(customerInfoModel?.data?.manager == 0){
        print(" user is not manager");
        isManager = false;
      } else {
        print(" user is  manager");
        isManager = true;
      }
      // get from model:
      // get image
      // get first name
      // bool manager
      // company id
      update();
    }).catchError((error) {
      print(error.toString());
    });
  }
}
