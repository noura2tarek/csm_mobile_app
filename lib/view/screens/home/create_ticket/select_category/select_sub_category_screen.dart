import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_strings_en.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectSubCategoryScreen extends StatelessWidget {
  SelectSubCategoryScreen({super.key});

  // these list from database stay english
  final List<String?> _subcategoriesNames = [
    AppStringsEn.networkAndSecurity,
    AppStringsEn.businessApplications,
    AppStringsEn.software,
  ];

  @override
  Widget build(BuildContext context) {
    //CategoryControllerImp controller = Get.find();
    // List<Data>? subCategoriesList = controller.subCategoriesList ?? [];
    // if(subCategoriesList.isNotEmpty) {
    //   subCategoriesList.forEach((element) {
    //     _subcategoriesNames.add(element.categoryName);
    //   });
    // }

    return GetBuilder<CategoryControllerImp>(
      builder: (controller) => ConditionalBuilder(
        condition: _subcategoriesNames.isNotEmpty,
        builder: (context) =>  Scaffold(
          appBar: CustomAppBar(
            title: "64".tr,
          ),
          body: Padding(
            padding: const EdgeInsetsDirectional.only(top: 8.0),
            child: ListView.separated(
              itemCount: _subcategoriesNames.length, // length of categories
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return CustomListTile(
                  itemTitle:  _subcategoriesNames[index] ?? "sun category Name",
                  onTab: (){
                    // get sub category items or issues
                   controller.getDataOfSubCat(subCatId: "subCategoriesList[index].id?? ""empty id" "");
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const MyDivider(
                  horizontalPadding: 0.0,
                );
              },
            ),
          ),
        ),
        fallback: (context) =>  const Center(child: CircularProgressIndicator(color: AppColors.primaryColor,)),
      ),
    );
  }
}
