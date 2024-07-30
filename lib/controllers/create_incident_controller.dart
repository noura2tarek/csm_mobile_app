//add incident method
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'auth/login_controller.dart';

abstract class CreateIncidentController extends GetxController {
  // add incident method
  addIncident();
}

class CreateIncidentControllerImp extends CreateIncidentController {
  String sDigitalCategoryId = '';
  String sDigitalSubCategoryId = '';
  String sDigitalItemId = '';

  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();


  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    super.onInit();
  }

  // List<items>? itemQuestionsList;
  // or issueQuestionsList from the same method and API
  @override
  addIncident() {
    DioHelper.postData(
      url: "",
      data: {
        "cn": "",
      },
      token: loginControllerImp.loginToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      update();
      // nav to questions -- create request details screen
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      print(error.toString());
    });
  }
}
