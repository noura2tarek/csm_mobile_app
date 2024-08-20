import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/category/category_controller.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectCategoryScreen extends StatelessWidget {
  const SelectCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CategoryControllerImp(), permanent: false);
    List<String?> _categoriesNames = [];
    return Scaffold(
      appBar: CustomAppBar(
        title: '64'.tr,
      ),
      body: GetBuilder<CategoryControllerImp>(
        builder: (controller) {
          List<CategoryData>? categoriesList = controller.categoriesList ?? [];

          if (categoriesList.isNotEmpty) {
            _categoriesNames = [];
            for (var element in categoriesList) {
              _categoriesNames.add(element.categoryName);
            }
          }
          return ConditionalBuilder(
            condition: categoriesList.isNotEmpty,
            builder: (context) {
              return Padding(
                padding: const EdgeInsetsDirectional.only(top: 8.0),
                child: ListView.separated(
                  itemCount: categoriesList.length,
                  // length of categories
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return CustomListTile(
                      itemTitle: _categoriesNames[index] ?? "category Name",
                      leadingIcon: Image.network(
                          height: 50.0,
                          width: 62.0,
                          fit: BoxFit.cover,
                          categoriesList[index].categoryIcon ??
                              "https://upload.wikimedia.org/wikipedia/commons/thumb/b/b1/Grey_background.jpg/424px-Grey_background.jpg?20140113173544"),
                      onTab: () {
                        //get sub category of selected category
                        if (categoriesList[index].subCategories.isNotEmpty) {
                          controller.subCategoriesList =
                              categoriesList[index].subCategories;
                        } else {
                          controller.subCategoriesList = [];
                        }
                        controller.selectedCategoryName =
                            categoriesList[index].categoryName ?? '';
                        controller.selectedCategoryId =
                            categoriesList[index].id ?? '';
                        Get.toNamed(
                          AppRoutes.selectSubCategoryRoute,
                          arguments: {
                            'sDigitalCategoryId': categoriesList[index].id,
                            'sDigitalCategoryName' : categoriesList[index].categoryName,
                          }
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const MyDivider(
                      horizontalPadding: 0.0,
                    );
                  },
                ),
              );
            },
            fallback: (BuildContext context) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            },
          );
        },
      ),
    );
  }
}

// final categoryIcons = {
//   Category.ItServices: Icons.lunch_dining_outlined,
//   Category.HRService: Icons.work_outline,
//   Category.FinanceService: Icons.travel_explore_outlined,
// };
