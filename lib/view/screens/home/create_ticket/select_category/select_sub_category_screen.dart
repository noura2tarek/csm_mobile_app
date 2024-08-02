import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:csm_app/controllers/sub_category_controller.dart';
import 'package:csm_app/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widgets/custom_appBar.dart';
import '../../../../widgets/myDivider.dart';
import '../../../../widgets/select_category/custom_list_tile.dart';

class SelectSubCategoryScreen extends StatelessWidget {
  const SelectSubCategoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    SubCategoryControllerImp controller = Get.put(
        SubCategoryControllerImp(), permanent: true);
    List<SubCategories> subCategoriesList = [];
    String selectedCategoryId = '';
    // these list from database stay english
    List<String?> _subCategoriesNames = [];

    subCategoriesList = controller.subCategoriesList;
    selectedCategoryId = controller.digitalCategoryId;
    if (subCategoriesList.isNotEmpty) {
      _subCategoriesNames = [];
      subCategoriesList.forEach((element) {
        _subCategoriesNames.add(element.subCategoryName);
      });
    }
      return Scaffold(
        appBar: CustomAppBar(
          title: "64".tr,
        ),
        body: GetBuilder<SubCategoryControllerImp>(
          builder: (controller) => ConditionalBuilder(
            condition: controller.subCategoriesList.isNotEmpty,
            builder: (context) =>
                Padding(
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
                          controller.getDataOfSubCat(
                            subCatId: controller.subCategoriesList[index].id ?? "",
                            sDigitalCategoryId: selectedCategoryId,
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
          ),
        ),
      );
    }
  }

