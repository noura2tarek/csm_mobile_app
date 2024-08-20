import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/category/category_controller.dart';
import '../../../../../controllers/category/sub_category_controller.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectSubCategoryScreen extends StatelessWidget {
  const SelectSubCategoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp subController =
        Get.put(SubCategoryControllerImp(), permanent: false);
    //CategoryControllerImp categoryController = Get.find();
    List<SubCategories> subCategoriesList = [];
    List<String?> _subCategoriesNames = [];

    return Scaffold(
      appBar: CustomAppBar(
        title: "64".tr,
      ),
      body: GetBuilder<CategoryControllerImp>(
        builder: (controller) {
          subCategoriesList = controller.subCategoriesList;
          if (subCategoriesList.isNotEmpty) {
            _subCategoriesNames = [];
            for (var element in subCategoriesList) {
              _subCategoriesNames.add(element.subCategoryName);
            }
          }
          return ConditionalBuilder(
            condition: subCategoriesList.isNotEmpty,
            builder: (context) => Padding(
              padding: const EdgeInsetsDirectional.only(top: 8.0),
              child: ListView.separated(
                itemCount: _subCategoriesNames.length,
                // length of categories
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return CustomListTile(
                    itemTitle:
                        _subCategoriesNames[index] ?? "sub category Name",
                    onTab: () {
                      // get sub category items or issues
                      // subController.sDigitalSubCategoryId = subCategoriesList[index].id ?? "";
                      //subController.sDigitalSubCategoryName = subCategoriesList[index].subCategoryName ?? "";
                      subController.getDataOfSubCat(
                        subCatId: subCategoriesList[index].id ?? "",
                        subCatName:
                            subCategoriesList[index].subCategoryName ?? "",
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
            ),
            fallback: (BuildContext context) {
              return const Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }
}
