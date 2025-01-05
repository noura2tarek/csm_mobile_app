import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/category/category_controller.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../widgets/custom_appbar.dart';
import '../../../../widgets/my_divider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectSubCategoryScreen extends StatelessWidget {
  const SelectSubCategoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp subController =
        Get.find<SubCategoryControllerImp>();
    List<SubCategories> subCategoriesList = [];
    List<String?> subCategoriesNames = [];

    return Scaffold(
      appBar: CustomAppBar(
        title: "64".tr,
      ),
      body: GetBuilder<CategoryControllerImp>(
        builder: (controller) {
          subCategoriesList = controller.subCategoriesList;
          if (subCategoriesList.isNotEmpty) {
            subCategoriesNames = [];
            for (var element in subCategoriesList) {
              subCategoriesNames.add(element.subCategoryName);
            }
          }
          return ConditionalBuilder(
            condition: subCategoriesList.isNotEmpty,
            builder: (context) => Padding(
              padding: const EdgeInsetsDirectional.only(top: 8.0),
              child: SubCategoriesListWidget(
                subCategoriesNames: subCategoriesNames,
                subController: subController,
                subCategoriesList: subCategoriesList,
              ),
            ),
            fallback: (BuildContext context) {
              return Center(
                child: Text(
                  '145'.tr,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/////////////////////////////////////////////////////////////
/*------------ Sub Categories List Widget -----------------*/
class SubCategoriesListWidget extends StatelessWidget {
  const SubCategoriesListWidget({
    super.key,
    required this.subCategoriesNames,
    required this.subController,
    required this.subCategoriesList,
  });

  final List<String?> subCategoriesNames;
  final SubCategoryControllerImp subController;
  final List<SubCategories> subCategoriesList;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      // length of categories
      itemCount: subCategoriesNames.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return CustomListTile(
          itemTitle: subCategoriesNames[index] ?? "NA",
          onTab: () {
            // get sub category items or issues
            subController.getDataOfSubCat(
              subCatId: subCategoriesList[index].id ?? "",
              subCatName: subCategoriesList[index].subCategoryName ?? "",
            );
          },
        );
      },
      separatorBuilder: (context, index) {
        return const MyDivider(
          horizontalPadding: 0.0,
        );
      },
    );
  }
}
