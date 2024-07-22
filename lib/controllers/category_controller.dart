import 'package:csm_app/controllers/auth/login_controller.dart';
import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_incident/select_incident_issue_screen.dart';
import 'package:get/get.dart';
import '../data/models/category_model.dart';
import '../view/screens/home/create_ticket/select_category/select_sub_category_screen.dart';

abstract class CategoryController extends GetxController {
  // abstract methods here
  getDCategoriesOfCompany({required String companyName, required String token});
  getSubCategoriesOfDCategory({required String categoryId,});
  getDataOfSubCat({required String subCatId,});

}

class CategoryControllerImp extends CategoryController {
  DigitalCategoryModel? categoryModel;
  List<Data>? categoriesList ;
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  // to get the value of ticket type
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();
  // List subCategoriesList
  List<Data>? subCategoriesList ;
 // List<ItemModel>? items;
  //List<IssueModel>? issues;

  @override
  void onInit() {
    super.onInit();
    categoriesList = [];
    subCategoriesList =[];
    getDCategoriesOfCompany(companyName: "loginControllerImp.userCompanyName", token: loginControllerImp.loginToken?? "");
  }

  @override
  getDCategoriesOfCompany({required String companyName, required String token}) {
    DioHelper.getData(
      url: "",
      data: {
        "cn": companyName,
      },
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
    // DioHelper.getData(
    //   url: "",
    //   data: {
    //     "cn": categoryId,
    //   },
    //   token: loginControllerImp.loginToken,
    // ).then((value) {
    //   categoryModel = DigitalCategoryModel.fromJson(value.data);
    //   print(categoryModel);
    //   print(categoryModel!.data!.length);  // list of categories
    //   subCategoriesList = categoryModel!.data;
    //   update();
      //nav to sub categories screen
      Get.to( () => SelectSubCategoryScreen() );

    // }).catchError((error) {
    //   print(error.toString());
    // });
  }
   @override
   void dispose() {
     super.dispose();
   }

  @override
  getDataOfSubCat({required String subCatId}) {
    // DioHelper.getData(
    //   url: "",
    //   data: {
    //     "cn": subCatId,
    //     "isRequest": chooseTicketController.request,
    //   },
    //   token: loginControllerImp.loginToken,
    // ).then((value) {
    //  // categoryModel = DigitalCategoryModel.fromJson(value.data);
    //  // print(categoryModel);
    //  // print(categoryModel!.data!.length);  // list of categories
    //   //subCategoriesList = categoryModel!.data;
    //   update();
      // nav to items screen or issues screen
      Get.to( () => SelectIncidentIssue() );

    // }).catchError((error) {
    //   print(error.toString());
    // });

  }


}
