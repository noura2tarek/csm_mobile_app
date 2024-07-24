import 'package:csm_app/controllers/auth/login_controller.dart';
import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:csm_app/data/models/sub_category_model.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_incident/select_incident_issue_screen.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/models/category_model.dart';
import '../view/screens/home/create_ticket/select_category/select_sub_category_screen.dart';

abstract class CategoryController extends GetxController {
  // abstract methods here
  getDCategoriesOfCompany({required String companyId, required String token});
  getSubCategoriesOfDCategory({required String categoryId,});
  getDataOfSubCat({required String subCatId,});

}

class CategoryControllerImp extends CategoryController {
  DigitalCategoryModel? categoryModel;
  DigitalSubCategoryModel? subCategoryModel;
  List<Data>? categoriesList ;
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  // to get the value of ticket type
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();
  // List subCategoriesList
  List<SubCatData>? subCategoriesList ;
 // List<ItemModel>? items;
  //List<IssueModel>? issues;

  @override
  void onInit() {
    super.onInit();
    categoriesList = [];
    subCategoriesList =[];
    getDCategoriesOfCompany(companyId: "loginControllerImp.userCompanyName", token: loginControllerImp.loginToken?? "");
  }

  @override
  getDCategoriesOfCompany({required String companyId, required String token}) {
    DioHelper.getData(
      url: "${ApiConstants.baseUrl}/digital-catalog/{$companyId}/company-id",
      token: token,
    ).then((value) {
      categoryModel = DigitalCategoryModel.fromJson(value.data);
      print(categoryModel);
      print(categoryModel!.data!.length);  // list of categories
      categoriesList = categoryModel!.data;
      update();
    }).catchError((error) {
      print(error.toString());
    });
  }


  @override
  getSubCategoriesOfDCategory({required String categoryId}) {
    //  DioHelper.getData(
    //    url: "http://localhost:5000/api/v1/digitalSubcategory/{$categoryId}/digital-category",
    //   data: {
    //     "digitalCategoryId": categoryId,
    //   },
    //   token: loginControllerImp.loginToken,
    // ).then((value) {
    //   subCategoryModel = DigitalSubCategoryModel.fromJson(value.data);
    //   print(subCategoryModel);
    //   print(subCategoryModel!.data!.length);  // list of categories
    //   subCategoriesList = subCategoryModel!.data;
    //   update();
    //   //nav to sub categories screen
    //   Get.to( () => SelectSubCategoryScreen() );
    //
    // }).catchError((error) {
    //   print(error.toString());
    // });
    Get.to( () => SelectSubCategoryScreen() );
  }


   // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({required String subCatId}) {
    DioHelper.getData(
      url: ApiConstants.getItemsOfSubCategories(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request? "request" : "incident",
      },
      token: loginControllerImp.loginToken,
    ).then((value) {
     // categoryModel = DigitalCategoryModel.fromJson(value.data);
     // print(categoryModel);
     // print(categoryModel!.data!.length);  // list of categories
      //subCategoriesList = categoryModel!.data;
      update();
      // nav to items screen or issues screen
      Get.to( () => SelectIncidentIssue() );

    }).catchError((error) {
      print(error.toString());
    });
      Get.toNamed(AppRoutes.selectCategoryItemRoute);

  }
  @override
  void dispose() {
    super.dispose();
  }


}
