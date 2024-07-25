import 'package:csm_app/controllers/home_layout_controller.dart';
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

  // List<ItemModel>? items;
  //List<IssueModel>? issues;

  @override
  void onInit() {
    super.onInit();
    categoriesList = [];
    // homeLayoutController.customerInfoModel!.data?.companyId
    getDCategoriesOfCompany(
        companyId: "153b916c-5ace-4026-ad27-9fafb0831552",
        token:
            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjlhZDZhMmMwLTI2ZGYtNDMxZC04NjRiLWYzNzk1NzM3MDcxYyIsImVtYWlsIjoiYWhtZWRAYWl0YmVnLmNvbSIsInVzZXJUeXBlIjoiYWdlbnQiLCJmaXJzdE5hbWUiOiJBaG1lZCIsIkxhc3ROYW1lIjoiQWxpIiwic3VwcG9ydFVzZXIiOjEsImltYWdlIjpudWxsLCJpYXQiOjE3MjE5MzY5ODIsImV4cCI6MTcyOTcxMjk4Mn0.gVJRUuqzbtu47hlTIRqx-zn2RFa6d4xyeszdFHcZ8hM");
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
      print(categoriesList![0].subCategories);
      update();
    }).catchError((error) {
      print(error.toString());
    });
  }


  // getSubCategories(){
  //   //get sub category of selected category
  //   if(categoriesList[index].subCategories.isNotEmpty){
  //     _subcategoriesNames = [];
  //     subCategoriesList = categoriesList[index].subCategories;
  //     subCategoriesList.forEach((element) {
  //       _subcategoriesNames.add(element.subCategoryName);
  //     });
  //   }
  //
  //  // Get.to(AppRoutes.selectSubCategoryRoute, parameters: subCategoriesList,);
  // }

  @override
  void dispose() {
    super.dispose();
  }
}
