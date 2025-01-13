import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:get/get.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/category_model.dart';
import '../home/home_layout_controller.dart';

abstract class CategoryController extends GetxController {
  // abstract methods here
  getDCategoriesOfCompany({required String companyId, required String token});
}

class CategoryControllerImp extends CategoryController {
  DigitalCategoryModel? categoryModel;
  List<CategoryData>? categoriesList;
  List<SubCategories> subCategoriesList = [];
  String selectedCategoryName = ' ';
  String selectedCategoryId = ' ';

  // To get the user company id
  late HomeLayoutControllerImp homeLayoutController;

  @override
  void onInit() {
    categoriesList = [];
    if (categoryModel != null) {
      categoryModel = null;
    }
    homeLayoutController = Get.find<HomeLayoutControllerImp>();
    super.onInit();
  }

  @override
  void onReady() {
    if (homeLayoutController.customerInfoModel != null) {
      getDCategoriesOfCompany(
        companyId: homeLayoutController.customerInfoModel!.data!.companyId,
        token: pToken,
      );
    }
    super.onReady();
  }

  bool isLoading = false;

  //-- Get Categories of user company --//
  @override
  getDCategoriesOfCompany({required String companyId, required String token}) {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getDigitalCategories(id: companyId),
      token: token,
    ).then((value) {
      isLoading = false;
      categoryModel = DigitalCategoryModel.fromJson(value.data);
      categoriesList = categoryModel!.data;
      update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  @override
  void onClose() {
    categoriesList = [];
    subCategoriesList = [];
    super.onClose();
  }
}
