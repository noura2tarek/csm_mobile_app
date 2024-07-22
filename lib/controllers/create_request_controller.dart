import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'auth/login_controller.dart';

abstract class CreateRequestController extends GetxController {

  getItemQuestions({required String itemId});
}

class CreateRequestControllerImp extends CreateRequestController {
  bool request = true;
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  @override
  void onInit() {
    super.onInit();
  }

  // List<items>? itemQuestionsList;

  @override
  getItemQuestions({required String itemId}) {
    DioHelper.getData(
      url: "",
      data: {
        "cn": itemId,

      },
      token: loginControllerImp.loginToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      // print(categoryModel!.data!.length);  // list of categories
      //itemQuestionsList = categoryModel!.data;
      update();
      // nav to items screen or issues screen
      //Get.to( () => SelectSubCategoryScreen(subCategoriesList = subCategoriesList) );

    }).catchError((error) {
      print(error.toString());
    });
    // nav to questions -- create request details screen
    Get.toNamed(AppRoutes.createRequestRoute);
  }


}
