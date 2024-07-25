import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/category_controller.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../core/utils/app_strings_en.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectCategoryScreen extends StatelessWidget {
  SelectCategoryScreen({super.key});

  // these list will get from database
  List<String?> _categoriesNames = [
    AppStringsEn.itServices,
    AppStringsEn.hrService,
    AppStringsEn.financeService,
  ];

  @override
  Widget build(BuildContext context) {
    CategoryControllerImp controller =
        Get.put(CategoryControllerImp(), permanent: true);
    List<CategoryData>? categoriesList = controller.categoriesList ?? [];
    List<SubCategories> subCategoriesList = [];
    if (categoriesList.isNotEmpty) {
      _categoriesNames = [];
      categoriesList.forEach((element) {
        _categoriesNames.add(element.categoryName);
      });
    }

    return GetBuilder<CategoryControllerImp>(
      init: CategoryControllerImp(),
      builder: (controller) => ConditionalBuilder(
        condition: _categoriesNames.isNotEmpty,
        builder: (context) => Scaffold(
          appBar: CustomAppBar(
            title: "64".tr,
          ),
          body: Padding(
            padding: const EdgeInsetsDirectional.only(top: 8.0),
            child: ListView.separated(
              itemCount: _categoriesNames.length,
              // length of categories
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return CustomListTile(
                  itemTitle: _categoriesNames[index] ?? "category Name",
                  onTab: () {
                    //get sub category of selected category
                    if (categoriesList[index].subCategories.isNotEmpty) {
                      subCategoriesList = categoriesList[index].subCategories;
                    } else {
                      subCategoriesList =[];
                    }
                    Get.toNamed(AppRoutes.selectSubCategoryRoute,
                        arguments: {'list': subCategoriesList});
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
        fallback: (context) => const Center(
            child: CircularProgressIndicator(
          color: AppColors.primaryColor,
        )),
      ),
    );
  }
}

enum Category {
  ItServices,
  HRService,
  FinanceService,
}

final categoryIcons = {
  Category.ItServices: Icons.lunch_dining_outlined,
  Category.HRService: Icons.work_outline,
  Category.FinanceService: Icons.travel_explore_outlined,
};
