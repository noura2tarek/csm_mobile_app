import 'package:csm_app/controllers/choose_ticket_type_controller.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/data_source/remote/dio_helper.dart';
import 'package:csm_app/view/screens/home/create_ticket/create_incident/select_incident_issue_screen.dart';
import 'package:get/get.dart';
import '../core/utils/app_routes.dart';
import '../data/models/category_model.dart';

abstract class SubCategoryController extends GetxController {
  // abstract methods here
  getDataOfSubCat({
    required String subCatId,
  });
}

class SubCategoryControllerImp extends SubCategoryController {
  DigitalCategoryModel? categoryModel;
  List<CategoryData>? categoriesList;

  // to get the value of ticket type
  ChooseTicketTypeControllerImp chooseTicketController = Get.find();
  List<SubCategories> subCategoriesList = [];


  // List<ItemModel>? items;
  //List<IssueModel>? issues;

  @override
  void onInit() {
    subCategoriesList = Get.arguments['list'];
    categoriesList = [];
    super.onInit();
  }


  //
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
  // get items or issues method according to ticket type and sub category id
  @override
  getDataOfSubCat({required String subCatId}) {
    DioHelper.getData(
      url: ApiConstants.getItemsOfSubCategories(id: subCatId),
      query: {
        "moduleType": chooseTicketController.request ? "request" : "incident",
      },
      token: pToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      // print(categoryModel!.data!.length);  // list of categories
      //subCategoriesList = categoryModel!.data;
      update();
      // nav to items screen or issues screen
      Get.to(() => SelectIncidentIssue());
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
