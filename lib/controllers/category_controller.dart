import 'package:csm_app/controllers/home_layout_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../data/models/category_model.dart';

abstract class CategoryController extends GetxController {
  // abstract methods here
  getDCategoriesOfCompany({required String companyId, required String token});
}

class CategoryControllerImp extends CategoryController {
  DigitalCategoryModel? categoryModel;
  List<CategoryData>? categoriesList;

  // to get the user company id
  HomeLayoutControllerImp homeLayoutController = Get.find();


  @override
  void onInit() {
    categoriesList = [];
    if(categoryModel != null){
      categoryModel = null;
    }
    getDCategoriesOfCompany(
      companyId: homeLayoutController.customerInfoModel!.data!.companyId,
      token: pToken,
    );
    super.onInit();
  }

  @override
  getDCategoriesOfCompany({required String companyId, required String token}) {
    DioHelper.getData(
      url: ApiConstants.getDigitalCategories(id: companyId),
      token: token,
    ).then((value) {
      categoryModel = DigitalCategoryModel.fromJson(value.data);
      print(categoryModel);
      print(
          "length of list of Categories ${categoryModel!.data!.length}"); // length of list of categories
      categoriesList = categoryModel!.data;
      print(categoriesList![0].subCategories.length);
      update();
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  void dispose() {
    super.dispose();
  }
}
