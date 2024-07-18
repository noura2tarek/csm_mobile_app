import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';

abstract class CategoryController extends GetxController {
  // abstract methods here
  getCategoriesOfCompany({required String companyName, required String token});

}

class CategoryControllerImp extends CategoryController {
  //late CategoryModel categoryModel;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  getCategoriesOfCompany({required String companyName, required  String token}) {
    DioHelper.getData(
      url: "",
      data: {
        "cn": companyName,
      },
      token: token,
    ).then((value) {
      //categoryModel = CategoryModel.fromJson(value.data);
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

}
